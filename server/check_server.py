"""Uji server RustDesk dari sisi klien, memakai protokol aslinya. Stdlib saja.

python check_server.py HOST KEY [--public]   (--public: 21118/21119 wajib tertutup)
"""
import argparse, os, socket, sys

T = 5


def varint(n):
    out = bytearray()
    while n > 0x7F:
        out.append(n & 0x7F | 0x80)
        n >>= 7
    return bytes(out + bytes([n]))


def field(num, val):
    if isinstance(val, int):
        return varint(num << 3) + varint(val)
    val = val.encode() if isinstance(val, str) else val
    return varint(num << 3 | 2) + varint(len(val)) + val


def parse(buf):
    """Protobuf datar -> {nomor field: nilai}."""
    out, i = {}, 0

    def rd():
        nonlocal i
        n = s = 0
        while True:
            b = buf[i]
            i += 1
            n |= (b & 0x7F) << s
            s += 7
            if b < 0x80:
                return n

    while i < len(buf):
        tag = rd()
        if tag & 7 == 0:
            out[tag >> 3] = rd()
        elif tag & 7 == 2:
            n = rd()
            out[tag >> 3] = buf[i : i + n]
            i += n
        else:
            raise ValueError(f"wire type {tag & 7}")
    return out


def frame(b):
    """BytesCodec hbb_common: 2 bit terbawah = panjang header - 1, little endian."""
    size = 1 if len(b) <= 0x3F else 2 if len(b) <= 0x3FFF else 3
    return (len(b) << 2 | size - 1).to_bytes(size, "little") + b


def recv_exact(s, n):
    buf = b""
    while len(buf) < n:
        chunk = s.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("koneksi ditutup server")
        buf += chunk
    return buf


def recv_frame(s):
    h = recv_exact(s, 1)
    h += recv_exact(s, h[0] & 3)
    return recv_exact(s, int.from_bytes(h, "little") >> 2)


def tcp(host, port):
    return socket.create_connection((host, port), T)


def udp_register(host):
    fam, *_, addr = socket.getaddrinfo(host, 21116, 0, socket.SOCK_DGRAM)[0]
    with socket.socket(fam, socket.SOCK_DGRAM) as s:
        s.settimeout(2)
        for _ in range(3):  # UDP boleh hilang
            s.sendto(field(6, field(1, "chk000001")), addr)
            try:
                return 7 in parse(s.recv(2048))
            except socket.timeout:
                pass
    return False


def nat_test(host):
    with tcp(host, 21115) as s:
        s.sendall(frame(field(20, b"")))
        return 21 in parse(recv_frame(s))


def punch_failure(host, key):
    with tcp(host, 21116) as s:
        s.sendall(frame(field(8, field(1, "chk000002") + field(3, key))))
        return parse(parse(recv_frame(s))[11]).get(3, 0)  # 0 ID_NOT_EXIST, 3 LICENSE_MISMATCH


def relay_ok(host, key):
    """Dua koneksi dengan uuid sama harus tersambung satu sama lain."""
    req = frame(field(18, field(2, os.urandom(16).hex()) + field(6, key)))
    with tcp(host, 21117) as a, tcp(host, 21117) as b:
        a.sendall(req)
        try:
            a.settimeout(1)
            a.recv(1)
            return False  # ditutup sebelum berpasangan
        except socket.timeout:
            a.settimeout(T)
        except ConnectionError:
            return False
        b.sendall(req)
        try:
            a.sendall(frame(b"ping"))
            return recv_frame(b) == b"ping"
        except (ConnectionError, socket.timeout):
            return False


def closed(host, port):
    try:
        with socket.create_connection((host, port), 2):
            return False
    except OSError:
        return True


def main():
    p = argparse.ArgumentParser()
    p.add_argument("host")
    p.add_argument("key")
    p.add_argument("--public", action="store_true")
    a = p.parse_args()
    if socket.gethostbyname(a.host).startswith("127."):
        sys.exit("Pakai IP non-loopback: hbbs/hbbr memperlakukan 127.0.0.1 sebagai konsol admin, bukan klien.")
    bad = "salah" + a.key[5:]
    checks = [
        ("21116/udp registrasi ID", lambda: udp_register(a.host)),
        ("21115/tcp uji NAT", lambda: nat_test(a.host)),
        ("21116/tcp key benar diterima", lambda: punch_failure(a.host, a.key) == 0),
        ("21116/tcp key salah ditolak", lambda: punch_failure(a.host, bad) == 3),
        ("21116/tcp tanpa key ditolak", lambda: punch_failure(a.host, "") == 3),
        ("21117/tcp relay meneruskan data", lambda: relay_ok(a.host, a.key)),
        ("21117/tcp relay key salah ditolak", lambda: not relay_ok(a.host, bad)),
        ("21117/tcp relay tanpa key ditolak", lambda: not relay_ok(a.host, "")),
    ]
    if a.public:
        checks += [(f"{n}/tcp tertutup", lambda n=n: closed(a.host, n)) for n in (21118, 21119)]
    failed = 0
    for name, fn in checks:
        try:
            ok, why = fn(), ""
        except Exception as e:  # port mati = cek gagal, lanjut ke cek berikutnya
            ok, why = False, f" ({type(e).__name__}: {e})"
        failed += not ok
        print(("OK    " if ok else "GAGAL ") + name + why)
    sys.exit(bool(failed))


if __name__ == "__main__":
    main()
