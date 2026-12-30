# /// script
# dependencies = ["segno==1.6.6"]
# ///
"""Buat paket klien siap pakai di dist/ dari host dan public key server.

uv run make_config.py HOST KEY [OWNER/REPO]

OWNER/REPO = sumber klien dan update-nya. Default rustdesk/rustdesk (versi resmi); pakai repo SuriotaDesk setelah rilis pertamanya terbit.
dist/ berisi key server: bagikan hanya ke tim, jangan taruh di repo publik.
"""
import base64, json, pathlib, re, struct, sys, zlib


def encode(host, key):
    """Format "Export Server Config" RustDesk: JSON -> base64url -> dibalik."""
    raw = json.dumps({"host": host, "relay": "", "api": "", "key": key}, separators=(",", ":"))
    return base64.urlsafe_b64encode(raw.encode()).decode().rstrip("=")[::-1]


def decode(s):
    s = s[::-1]
    return json.loads(base64.urlsafe_b64decode(s + "=" * (-len(s) % 4)))


def rgba_png(matrix, scale=10, border=4):
    """PNG RGBA 8-bit. Pemindai galeri RustDesk membaca 4 byte per piksel, PNG 1-bit bawaan segno gagal terbaca."""
    n = len(matrix) + 2 * border
    white, black = b"\xff\xff\xff\xff", b"\x00\x00\x00\xff"
    rows = [[0] * n] * border + [[0] * border + list(m) + [0] * border for m in matrix] + [[0] * n] * border
    raw = b"".join((b"\0" + b"".join((black if c else white) * scale for c in row)) * scale for row in rows)
    chunk = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
    head = struct.pack(">IIBBBBB", n * scale, n * scale, 8, 6, 0, 0, 0)
    return b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", head) + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b"")


def main():
    host, key, *rest = sys.argv[1:]
    repo = rest[0] if rest else "rustdesk/rustdesk"
    if not re.fullmatch(r"[\w.-]+/[\w.-]+", repo):
        sys.exit("REPO harus OWNER/REPO")
    if not re.fullmatch(r"[A-Za-z0-9.-]+", host):
        sys.exit("HOST tidak valid")
    if len(base64.b64decode(key, validate=True)) != 32:
        sys.exit("KEY harus isi id_ed25519.pub (public key), bukan private key")
    cfg = encode(host, key)
    assert decode(cfg)["host"] == host and decode(cfg)["key"] == key

    import segno

    here = pathlib.Path(__file__).parent
    dist = here / "dist"
    dist.mkdir(exist_ok=True)
    for name in ("install-windows.ps1", "install-linux.sh"):
        text = (here / name).read_text(encoding="utf-8")
        assert all(text.count(k) == 1 for k in ("__CONFIG__", "__HOST__", "__REPO__"))
        (dist / name).write_text(text.replace("__CONFIG__", cfg).replace("__HOST__", host).replace("__REPO__", repo), encoding="utf-8", newline="\n")
    (dist / "android-qr.png").write_bytes(rgba_png(segno.make("config=" + cfg, error="m").matrix))
    (dist / "config.txt").write_text(cfg + "\n")
    print("dist/ siap: install-windows.ps1, install-linux.sh, android-qr.png, config.txt")


if __name__ == "__main__":
    main()
