"""Siapkan source SuriotaDesk di fork/build: clone rilis RustDesk, terapkan patch, arahkan update ke repo kita.

python prepare.py TAG        (1.5.5 = rilis RustDesk, 1.5.5-2 = revisi kedua kita di atasnya; stdlib saja, perlu git)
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
    crlf = s.count("\r\n") == s.count("\n")  # sebagian file upstream seluruhnya CRLF, dan harus tetap begitu
    if crlf:
        s = s.replace("\r\n", "\n")
    for old, new in pairs:
        if old not in s:
            sys.exit(f"{path}: {old!r} tidak ditemukan, upstream berubah. Perbarui prepare.py.")
        s = s.replace(old, new)
    f.write_bytes((s.replace("\n", "\r\n") if crlf else s).encode())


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


def nama_exe():
    """Installer tidak mengganti nama exe: service dan shortcut menunjuk SuriotaDesk.exe, jadi paketnya harus berisi nama itu.
    Folder ekstrak mengikuti nama exe, jadi versi portabel juga tidak lagi menimpa milik RustDesk resmi. MSI tetap butuh nama asli."""
    asli, kita = "../../rustdesk/rustdesk.exe", "../../rustdesk/SuriotaDesk.exe"
    baris = "          python3 ./generate.py -f ../../rustdesk/ -o . -e "
    edit(".github/workflows/flutter-build.yml", [(f"{baris}{asli}\n", f"          mv {asli} {kita}\n{baris}{kita}\n          mv {kita} {asli}\n")])


def tampilan():
    """Pasang tampilan SuriotaDesk: komponen dan font baru dari tampilan/flutter, lalu titik sambungnya di kode upstream."""
    git("apply", "--index", str(HERE / "tampilan" / "tampilan.patch"))
    shutil.copytree(HERE / "tampilan" / "flutter", BUILD / "flutter", dirs_exist_ok=True)
    git("add", "-f", "--", "flutter/lib/suriota.dart", "flutter/assets/fonts")


REVISI_RS = '''/// SURIOTA: release "1.5.5-2" is our second build on top of RustDesk 1.5.5. The app version stays 1.5.5.
pub(crate) const SURIOTA_REVISION: u32 = 0;

fn split_release_id(release_id: &str) -> (&str, u32) {
    let id = release_id.strip_prefix('v').unwrap_or(release_id);
    if let Some((base, revision)) = id.split_once('-') {
        if revision.bytes().all(|b| b.is_ascii_digit()) && !revision.starts_with('0') {
            if let Ok(n) = revision.parse() {
                return (base, n);
            }
        }
    }
    (id, 0)
}

fn is_newer_release(release_id: &str, version: &str, revision: u32) -> bool {
    let (base, n) = split_release_id(release_id);
    (get_version_number(base), n) > (get_version_number(version), revision)
}

'''

REVISI_UJI = '''    #[test]
    fn suriota_revisions_are_ordered() {
        assert_eq!(display_version_from_release_id("1.5.5-12").unwrap(), "1.5.5");
        for bad in ["1.5.5-", "1.5.5-0", "1.5.5-rc1", "1.5.5-2-3", "1.5.5-+2"] {
            assert!(display_version_from_release_id(bad).is_err(), "{bad}");
        }
        assert!(is_newer_release("1.5.5-3", "1.5.5", 2));
        assert!(is_newer_release("1.5.5-10", "1.5.5", 9));
        assert!(is_newer_release("1.5.6", "1.5.5", 12));
        assert!(!is_newer_release("1.5.5-3", "1.5.5", 3));
        assert!(!is_newer_release("1.5.5", "1.5.5", 2));
        assert!(!is_newer_release("1.5.4-9", "1.5.5", 0));
    }

'''


def revisi(n):
    """Upstream menolak tag berakhiran -N, jadi revisi kita tidak akan pernah ditawarkan sebagai update."""
    fn = "pub(crate) fn display_version_from_release_id("
    uji = "    #[test]\n    fn rejects_untrusted_release_urls_and_unstable_versions() {"
    edit("src/common.rs", [
        (fn, REVISI_RS.replace("u32 = 0;", f"u32 = {n};") + fn),
        ("let display_version = release_id.strip_prefix('v').unwrap_or(release_id);", "let (display_version, _) = split_release_id(release_id);"),
        ("    let latest_release_version = display_version_from_release_id(&release_id)?;", "    display_version_from_release_id(&release_id)?;"),
        ("if get_version_number(&latest_release_version) > get_version_number(crate::VERSION) {", "if is_newer_release(&release_id, crate::VERSION, SURIOTA_REVISION) {"),
        (uji, REVISI_UJI + uji)])
    if n:
        edit("flutter/lib/desktop/pages/desktop_setting_page.dart", [("Text('${translate('Version')}: $version')", f"Text('${{translate('Version')}}: $version-{n}')")])


def main():
    tag = sys.argv[1]
    cfg = json.loads((HERE / "config.json").read_text())
    m = re.fullmatch(r"(\d+\.\d+\.\d+)(?:-([1-9]\d*))?", tag)
    if not m:
        sys.exit("TAG harus x.y.z atau x.y.z-N")
    if not re.fullmatch(r"[\w.-]+/[\w.-]+", cfg["repo"]):
        sys.exit("config.json: repo harus OWNER/REPO")
    key = base64.b64decode(cfg["update_public_key"], validate=True)
    if len(key) != 32:
        sys.exit("config.json: update_public_key kosong/salah, jalankan setup_github.py dulu")
    if BUILD.exists():
        sys.exit("fork/build sudah ada, pindahkan dulu")

    git("-c", "advice.detachedHead=false", "clone", "-q", "--depth", "1", "--branch", m[1], "--recurse-submodules",
        "--shallow-submodules", "https://github.com/rustdesk/rustdesk.git", str(BUILD), cwd=HERE)
    git("checkout", "-q", "--orphan", "suriota")  # tanpa riwayat: clone dangkal tidak bisa di-push
    git("apply", "--index", str(HERE / "suriota.patch"))
    merek()
    tampilan()
    unzip_windows()
    nama_exe()
    revisi(int(m[2] or 0))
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
