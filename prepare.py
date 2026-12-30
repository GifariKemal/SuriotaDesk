"""Siapkan source SuriotaDesk di fork/build: clone rilis RustDesk, terapkan patch, arahkan update ke repo kita.

python prepare.py TAG        (mis. 1.5.5; stdlib saja, perlu git)
"""
import base64, json, pathlib, re, shutil, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
BUILD = HERE / "build"


def git(*a, cwd=BUILD):
    subprocess.run(["git", "-c", "core.longpaths=true", "-c", "core.autocrlf=false", *a], cwd=cwd, check=True)


def edit(path, pairs):
    """Ganti teks; berhenti bila upstream berubah dan teksnya tidak ada lagi."""
    f = BUILD / path
    s = f.read_bytes().decode()
    for old, new in pairs:
        if old not in s:
            sys.exit(f"{path}: {old!r} tidak ditemukan, upstream berubah. Perbarui prepare.py.")
        s = s.replace(old, new)
    f.write_bytes(s.encode())


def merek():
    """Pasang brand Jembatan: ikon dari fork/merek (dibuat brand/jembatan.py), warna, dan nama produk."""
    src = HERE / "merek"
    baru = {"flutter/assets/logo_light.png", "flutter/assets/logo_dark.png"}
    for f in sorted(p for p in src.rglob("*") if p.is_file()):
        rel = f.relative_to(src).as_posix()
        if rel not in baru and not (BUILD / rel).exists():
            sys.exit(f"{rel} tidak ada lagi di upstream. Perbarui brand/jembatan.py.")
        shutil.copyfile(f, BUILD / rel)
    # Laut #12355B hilang di mode gelap (kontras 1,4), jadi aksen memakai Laut terang: 4,9 ke putih, 3,6 ke #18191E.
    edit("flutter/lib/common.dart", [("0xFF0071FF", "0xFF2F74B8"), ("0x770071FF", "0x772F74B8"), ("0xAA0071FF", "0xAA2F74B8"),
                                     ("0xFF2C8CFF", "0xFF2F74B8"), ("0xFF00B6F0", "0xFF2F74B8"), ("primary: Colors.blue", "primary: accent")])
    edit("flutter/android/app/src/main/res/values/ic_launcher_background.xml", [("#ffffff", "#1C5FA8")])
    edit("flutter/windows/runner/Runner.rc", [('"FileDescription", "RustDesk Remote Desktop"', '"FileDescription", "SuriotaDesk"'),
                                              ('"ProductName", "RustDesk"', '"ProductName", "SuriotaDesk"'),
                                              ('"CompanyName", "Purslane Tech Pte. Ltd."', '"CompanyName", "PT Surya Inovasi Prioritas (SURIOTA)"')])
    # Yang diunduh pemakai adalah exe pembungkus (libs/portable). LegalCopyright RustDesk sengaja dibiarkan: itu hak cipta mereka.
    for f in ("Cargo.toml", "libs/portable/Cargo.toml"):
        edit(f, [('ProductName = "RustDesk"', 'ProductName = "SuriotaDesk"\nCompanyName = "PT Surya Inovasi Prioritas (SURIOTA)"'),
                 ('FileDescription = "RustDesk Remote Desktop"', 'FileDescription = "SuriotaDesk"')])
    git("add", "-A", "--", "res", "flutter", "Cargo.toml", "libs/portable/Cargo.toml")
    git("add", "-f", "--", *sorted(baru))  # .gitignore upstream mengabaikan logo.png dan variannya


def unzip_windows():
    """Image windows-2022 GitHub tidak lagi berisi unzip (Des 2026), jadi flutter-action gagal diam-diam. Sama dengan perbaikan di master RustDesk."""
    f = BUILD / ".github/workflows/flutter-build.yml"
    asli = f.read_bytes().decode()
    if "Ensure unzip is available" in asli:
        return  # rilis upstream sudah memuatnya
    nl = "\r\n" if "\r\n" in asli else "\n"
    kepala, job, isi = asli.replace("\r\n", "\n").partition("\n  build-for-windows-flutter:\n")
    awal = "      - name: Install flutter\n"
    if awal not in isi.split("\n  build-for-windows-sciter:\n")[0]:
        sys.exit(f"{f}: langkah Install flutter untuk Windows berubah. Perbarui unzip_windows().")
    isi = isi.replace(awal, """      - name: Ensure unzip is available for Flutter
        shell: bash
        run: |
          if ! command -v unzip >/dev/null; then
            choco install unzip --yes --no-progress
            echo "C:/ProgramData/chocolatey/bin" >> "$GITHUB_PATH"
          fi

""" + awal, 1)
    f.write_bytes((kepala + job + isi).replace("\n", nl).encode())


def tampilan():
    """Pasang tampilan SuriotaDesk: komponen dan font baru dari tampilan/flutter, lalu titik sambungnya di kode upstream."""
    git("apply", "--index", str(HERE / "tampilan" / "tampilan.patch"))
    shutil.copytree(HERE / "tampilan" / "flutter", BUILD / "flutter", dirs_exist_ok=True)
    git("add", "-f", "--", "flutter/lib/suriota.dart", "flutter/assets/fonts")


def main():
    tag = sys.argv[1]
    cfg = json.loads((HERE / "config.json").read_text())
    if not re.fullmatch(r"\d+\.\d+\.\d+", tag):
        sys.exit("TAG harus x.y.z")
    if not re.fullmatch(r"[\w.-]+/[\w.-]+", cfg["repo"]):
        sys.exit("config.json: repo harus OWNER/REPO")
    key = base64.b64decode(cfg["update_public_key"], validate=True)
    if len(key) != 32:
        sys.exit("config.json: update_public_key kosong/salah, jalankan setup_github.py dulu")
    if BUILD.exists():
        sys.exit("fork/build sudah ada, pindahkan dulu")

    git("-c", "advice.detachedHead=false", "clone", "-q", "--depth", "1", "--branch", tag, "--recurse-submodules",
        "--shallow-submodules", "https://github.com/rustdesk/rustdesk.git", str(BUILD), cwd=HERE)
    git("checkout", "-q", "--orphan", "suriota")  # tanpa riwayat: clone dangkal tidak bisa di-push
    git("apply", "--index", str(HERE / "suriota.patch"))
    merek()
    tampilan()
    unzip_windows()
    git("rm", "-qf", "flutter/build_fdroid.sh", ".github/workflows/fdroid.yml")  # F-Droid tidak dipakai, dan memicu false positive secret-scan

    owner, repo = cfg["repo"].split("/")
    url = ("github.com/rustdesk/rustdesk/releases", f"github.com/{owner}/{repo}/releases")
    edit("src/common.rs", [url, ('["rustdesk", "rustdesk", "releases"', f'["{owner}", "{repo}", "releases"')])
    edit("src/updater/artifact.rs", [url, ('owner != "rustdesk"', f'owner != "{owner}"'), ('repo != "rustdesk"', f'repo != "{repo}"')])
    edit("src/update_metadata_tests.rs", [url])
    edit("flutter/lib/desktop/pages/desktop_home_page.dart", [url])
    edit("flutter/lib/mobile/pages/connection_page.dart", [url])
    f = BUILD / "src/update_metadata.rs"
    s, n = re.subn(r"(public_key: \[)[\d,\s]+(\])", lambda m: m[1] + ", ".join(map(str, key)) + m[2], f.read_bytes().decode())
    if n != 1:
        sys.exit("src/update_metadata.rs: public key update tidak ditemukan tepat sekali")
    f.write_bytes(s.encode())
    left = subprocess.run(["git", "grep", "-lE", r"api\.rustdesk\.com/version|github\.com/rustdesk/rustdesk/releases", "--", "src", "flutter/lib"],
                          cwd=BUILD, capture_output=True, text=True).stdout.split()
    if left:
        sys.exit(f"Masih menunjuk rilis upstream: {left}")
    git("-c", "user.name=suriota-bot", "-c", "user.email=noreply@users.noreply.github.com", "commit", "-qam", f"SuriotaDesk {tag}")
    print(f"Siap: {BUILD} (SuriotaDesk {tag}, update dari {cfg['repo']})")


if __name__ == "__main__":
    main()
