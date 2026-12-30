# Pasang klien remote SURIOTA, arahkan ke server kita, aktifkan auto-update. Jalankan sebagai Administrator.
#   .\install-windows.ps1               PC yang dijaga orang (ID + one-time password, seperti AnyDesk)
#   .\install-windows.ps1 -Unattended   PC/server tanpa operator (password permanen acak, dicetak sekali)
#Requires -RunAsAdministrator
param([switch]$Unattended)
$ErrorActionPreference = 'Stop'
$cfg = '__CONFIG__'
$server = '__HOST__'
$repo = '__REPO__'
$official = $repo -eq 'rustdesk/rustdesk'
$app = if ($official) { 'RustDesk' } else { 'SuriotaDesk' }
$exe = "$env:ProgramFiles\$app\$app.exe"
$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x86_64' }

$tmp = Join-Path $env:TEMP ([guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
    [Net.ServicePointManager]::SecurityProtocol = 'Tls12'
    $ProgressPreference = 'SilentlyContinue'
    $rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -UseBasicParsing
    $ver = $rel.tag_name -replace '-\d+$' # 1.5.5-3 = revisi kita; nama file dan versi exe tetap 1.5.5
    $asset = $rel.assets | Where-Object name -eq "rustdesk-$ver-$arch.exe"
    if (-not $asset -or $asset.digest -notmatch '^sha256:[0-9a-f]{64}$') { throw "Installer $ver tidak ditemukan di $repo." }
    $setup = "$tmp\rustdesk.exe"
    Invoke-WebRequest $asset.browser_download_url -OutFile $setup -UseBasicParsing
    if ("sha256:$((Get-FileHash $setup -Algorithm SHA256).Hash)" -ne $asset.digest) { throw 'Checksum installer tidak cocok, dibatalkan.' }
    if ($official) {
        $sig = Get-AuthenticodeSignature $setup
        if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch '^CN=Purslane,') { throw 'Tanda tangan installer tidak valid, dibatalkan.' }
    }
    $old = (Get-CimInstance Win32_Service -Filter "Name='$app'").ProcessId
    Start-Process $setup '--silent-install'
    # installer melepas proses anak, jadi yang ditunggu service-nya
    $limit = (Get-Date).AddMinutes(3)
    while ($true) {
        $svc = Get-CimInstance Win32_Service -Filter "Name='$app'"
        # PID harus baru: pada pasang ulang, service lama masih Running sebelum installer bekerja
        if ($svc.State -eq 'Running' -and $svc.ProcessId -ne $old -and (Get-Item $exe -ErrorAction SilentlyContinue).VersionInfo.ProductVersion -like "$ver*" -and
            (Get-CimInstance Win32_Process -Filter "Name='$app.exe'" | Where-Object CommandLine -match '--server')) { break }
        if ((Get-Date) -gt $limit) { throw "Service $app tidak jalan setelah 3 menit." }
        Start-Sleep 2
    }
    Start-Sleep 5
} finally { Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue }

# "| Out-String" memaksa PowerShell menunggu exe GUI selesai
function Invoke-Client { (& $exe @args | Out-String).Trim() }
Invoke-Client --config $cfg | Out-Null
if ((Invoke-Client --option custom-rendezvous-server) -ne $server) { throw 'Config server gagal diterapkan.' }
Invoke-Client --option allow-auto-update Y | Out-Null

if ($Unattended) {
    $abc = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789'
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    $b = New-Object byte[] 1
    $pw = ''
    while ($pw.Length -lt 20) { $rng.GetBytes($b); if ($b[0] -lt 224) { $pw += $abc[$b[0] % 56] } } # 224 = 4*56, tanpa bias
    if ((Invoke-Client --password $pw) -ne 'Done!') { throw 'Password permanen gagal dipasang.' }
    Invoke-Client --option verification-method use-permanent-password | Out-Null
    Invoke-Client --option approve-mode password | Out-Null
    "Password : $pw   (simpan di password manager, tidak ditampilkan lagi)"
}
"ID       : $(Invoke-Client --get-id)"
"Server   : $(Invoke-Client --option custom-rendezvous-server)"
