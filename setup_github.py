"""Siapkan repo rilis SuriotaDesk.

python setup_github.py keys    lokal saja: buat key update + keystore Android di ~/.secrets/suriotadesk, isi config.json
python setup_github.py repo    KELUAR ke GitHub: buat repo PUBLIK, pasang kunci, lalu push
python setup_github.py kunci   KELUAR ke GitHub: hanya pasang environment, secret, dan deploy key di repo yang sudah ada

Butuh: gh (sudah login), git, openssl, keytool (JDK), ssh-keygen. Cadangkan ~/.secrets/suriotadesk:
kalau hilang, perangkat yang sudah terpasang tidak bisa menerima update lagi.
"""
import base64, json, pathlib, secrets, shutil, subprocess, sys, tempfile

HERE = pathlib.Path(__file__).resolve().parent
DIR = pathlib.Path.home() / ".secrets" / "suriotadesk"
CFG = HERE / "config.json"
ENV = "main-only"


def run(*a, **k):
    return subprocess.run([shutil.which(a[0]) or a[0], *a[1:]], check=True, stdout=subprocess.PIPE, **k).stdout


def keys():
    if DIR.exists():
        sys.exit(f"{DIR} sudah ada, tidak ditimpa")
    DIR.mkdir(parents=True)
    pem = run("openssl", "genpkey", "-algorithm", "ed25519")
    # DER ed25519: 32 byte terakhir adalah seed (private) / public key
    seed = run("openssl", "pkey", "-outform", "DER", input=pem)[-32:]
    pub = run("openssl", "pkey", "-pubout", "-outform", "DER", input=pem)[-32:]
    (DIR / "update_seed.b64").write_text(base64.b64encode(seed).decode())
    pw = secrets.token_urlsafe(24)
    (DIR / "android_keystore.pass").write_text(pw)
    run("keytool", "-genkeypair", "-keystore", str(DIR / "android.jks"), "-storetype", "PKCS12", "-storepass:file", str(DIR / "android_keystore.pass"),
        "-alias", "suriotadesk", "-keyalg", "RSA", "-keysize", "4096", "-validity", "18250", "-dname", "CN=SuriotaDesk, O=PT Surya Inovasi Prioritas (SURIOTA), C=ID")
    run("ssh-keygen", "-q", "-t", "ed25519", "-N", "", "-C", "suriotadesk-sync", "-f", str(DIR / "deploy_key"))
    if sys.platform == "win32":
        run("icacls", str(DIR), "/inheritance:r", "/grant", f"{run('whoami', text=True).strip()}:(OI)(CI)F", "*S-1-5-18:(OI)(CI)F")
    cfg = json.loads(CFG.read_text())
    cfg["update_public_key"] = base64.b64encode(pub).decode()
    CFG.write_text(json.dumps(cfg, indent=2) + "\n")
    print(f"Key dibuat di {DIR}. Cadangkan folder itu.")


def kunci():
    cfg = json.loads(CFG.read_text())
    R = cfg["repo"]
    if not cfg["update_public_key"] or not DIR.exists():
        sys.exit("Jalankan dulu: python setup_github.py keys")
    api = lambda path, method, body: run("gh", "api", "-X", method, f"repos/{R}{path}", "--input", "-", input=json.dumps(body).encode())
    secret = lambda name, val: run("gh", "secret", "set", name, "-R", R, "--env", ENV, input=val)

    api("/actions/permissions/workflow", "PUT", {"default_workflow_permissions": "write", "can_approve_pull_request_reviews": False})
    # Secret hanya terbaca workflow di branch main, bukan di tag yang berisi kode upstream
    api(f"/environments/{ENV}", "PUT", {"deployment_branch_policy": {"protected_branches": False, "custom_branch_policies": True}})
    api(f"/environments/{ENV}/deployment-branch-policies", "POST", {"name": "main", "type": "branch"})
    secret("RUSTDESK_UPDATE_ED25519_SEED", (DIR / "update_seed.b64").read_bytes())
    secret("ANDROID_KEYSTORE_BASE64", base64.b64encode((DIR / "android.jks").read_bytes()))
    secret("ANDROID_KEYSTORE_PASSWORD", (DIR / "android_keystore.pass").read_bytes())
    secret("SYNC_DEPLOY_KEY", (DIR / "deploy_key").read_bytes())
    run("gh", "variable", "set", "RUSTDESK_UPDATE_ED25519_PUBLIC_KEY", "-R", R, "--body", cfg["update_public_key"])
    run("gh", "repo", "deploy-key", "add", str(DIR / "deploy_key.pub"), "-R", R, "--allow-write", "--title", "sync")


def repo():
    R = json.loads(CFG.read_text())["repo"]
    run("gh", "repo", "create", R, "--public", "--description", "Klien remote desktop SURIOTA, turunan RustDesk (AGPL-3.0)")
    kunci()
    with tempfile.TemporaryDirectory() as t:
        shutil.copytree(HERE, t, dirs_exist_ok=True, ignore=shutil.ignore_patterns("build", "__pycache__"))
        for c in (["init", "-q", "-b", "main"], ["add", "."], ["commit", "-qm", "SuriotaDesk: patch dan pipeline update"],
                  ["push", "-q", f"https://github.com/{R}.git", "main"]):
            run("git", "-c", "core.autocrlf=false", *c, cwd=t)
    run("gh", "workflow", "run", "sync.yml", "-R", R)
    print(f"Selesai: https://github.com/{R}/actions")


if __name__ == "__main__":
    {"keys": keys, "kunci": kunci, "repo": repo}[sys.argv[1] if len(sys.argv) > 1 else sys.exit(__doc__)]()
