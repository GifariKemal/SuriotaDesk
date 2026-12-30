#!/usr/bin/env bash
# Pasang klien remote SURIOTA (Debian/Ubuntu), arahkan ke server kita, aktifkan auto-update. Jalankan dengan sudo.
#   sudo bash install-linux.sh                PC yang dijaga orang (ID + one-time password)
#   sudo bash install-linux.sh --unattended   mesin tanpa operator (password permanen acak, dicetak sekali)
set -euo pipefail
CFG='__CONFIG__'
HOST='__HOST__'
REPO='__REPO__'
[ "$(id -u)" = 0 ] || { echo 'Jalankan dengan sudo.' >&2; exit 1; }
export DEBIAN_FRONTEND=noninteractive
command -v curl >/dev/null && command -v python3 >/dev/null || { apt-get update -qq; apt-get install -y -qq curl python3 >/dev/null; }

# Dipakai untuk pasang pertama dan oleh timer harian
cat > /usr/local/sbin/rustdesk-update <<EOF
#!/usr/bin/env bash
REPO='$REPO'
EOF
cat >> /usr/local/sbin/rustdesk-update <<'EOF'
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
case "$(dpkg --print-architecture)" in amd64) A=x86_64 ;; arm64) A=aarch64 ;; *) echo 'Arsitektur tidak didukung.' >&2; exit 1 ;; esac
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
chmod 755 "$T" # user _apt harus bisa membaca .deb
curl -fsSL --retry 3 -o "$T/r.json" "https://api.github.com/repos/$REPO/releases/latest"
INFO=$(python3 - "$T/r.json" "$A" <<'PY'
import json, re, sys
r = json.load(open(sys.argv[1]))
tag = r["tag_name"]
assert re.fullmatch(r"\d+\.\d+\.\d+(-[1-9]\d*)?", tag), tag
a = next(a for a in r["assets"] if a["name"] == f"rustdesk-{tag.split('-')[0]}-{sys.argv[2]}.deb")
algo, sha = a["digest"].split(":")
assert algo == "sha256" and re.fullmatch(r"[0-9a-f]{64}", sha)
print(tag, sha, a["browser_download_url"])
PY
)
read -r TAG SHA URL <<<"$INFO"
# Update yang terputus (mati listrik, disk penuh) meninggalkan paket setengah terpasang: anggap belum terpasang
CUR=0
[ "$(dpkg-query -W -f '${db:Status-Status}' rustdesk 2>/dev/null || true)" = installed ] && CUR=$(dpkg-query -W -f '${Version}' rustdesk) || dpkg --configure -a || true
# dpkg hanya mencatat x.y.z; tanpa catatan ini revisi x.y.z-N dipasang ulang tiap malam
MARK=/var/lib/rustdesk-update.tag
M=$(cat "$MARK" 2>/dev/null || true)
if [ "${M%%-*}" = "$CUR" ]; then CUR=$M; fi
dpkg --compare-versions "$TAG" gt "$CUR" || { echo "Sudah terbaru ($CUR)"; exit 0; }
# --cm hanya hidup selama ada sesi remote masuk; jangan putus sesi itu, coba lagi besok
if pgrep -f 'rustdesk --cm' >/dev/null; then echo 'Ada sesi remote aktif, update ditunda.'; exit 0; fi
curl -fsSL --retry 3 -o "$T/rustdesk.deb" "$URL"
echo "$SHA  $T/rustdesk.deb" | sha256sum -c --quiet
apt-get update -qq
apt-get install -y -qq --reinstall "$T/rustdesk.deb" >/dev/null
systemctl enable -q --now rustdesk # prerm paket mematikan service saat upgrade
echo "$TAG" > "$MARK"
echo "Terpasang: $CUR -> $TAG"
EOF
chmod 755 /usr/local/sbin/rustdesk-update
cat > /etc/systemd/system/rustdesk-update.service <<'EOF'
[Unit]
Description=Update klien RustDesk
Wants=network-online.target
After=network-online.target
[Service]
Type=oneshot
ExecStart=/usr/local/sbin/rustdesk-update
EOF
cat > /etc/systemd/system/rustdesk-update.timer <<'EOF'
[Unit]
Description=Update harian klien RustDesk
[Timer]
OnCalendar=*-*-* 03:00
RandomizedDelaySec=2h
Persistent=true
[Install]
WantedBy=timers.target
EOF
/usr/local/sbin/rustdesk-update
systemctl daemon-reload
systemctl enable -q --now rustdesk rustdesk-update.timer

opt() { rustdesk --option "$@" 2>/dev/null; }
# Tanpa proses --server, CLI menulis file miliknya sendiri dan membacanya kembali: terlihat berhasil padahal service belum tahu
for _ in $(seq 60); do pgrep -f 'rustdesk --server' >/dev/null && break; sleep 1; done
pgrep -f 'rustdesk --server' >/dev/null || { echo 'Proses rustdesk --server tidak jalan. Cek systemctl status rustdesk.' >&2; exit 1; }
sleep 3
rustdesk --config "$CFG" >/dev/null 2>&1 || true
[ "$(opt custom-rendezvous-server)" = "$HOST" ] || { echo 'Config server gagal diterapkan.' >&2; exit 1; }

if [ "${1:-}" = --unattended ]; then
  PW=$(python3 -c 'import secrets;print(secrets.token_urlsafe(15))')
  for i in $(seq 15); do # proses --server baru siap beberapa detik setelah service hidup
    [ "$(rustdesk --password "$PW" 2>/dev/null | tail -1)" = 'Done!' ] && break
    [ "$i" -lt 15 ] || { echo 'Klien terpasang, tapi password gagal dipasang. Cek systemctl status rustdesk, lalu jalankan ulang skrip ini.' >&2; exit 1; }
    sleep 1
  done
  opt verification-method use-permanent-password
  opt approve-mode password
  echo "Password : $PW   (simpan di password manager, tidak ditampilkan lagi)"
fi
echo "ID       : $(rustdesk --get-id 2>/dev/null | tail -1)"
echo "Server   : $(opt custom-rendezvous-server)"
