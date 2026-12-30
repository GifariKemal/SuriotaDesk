<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-id-gelap.svg">
    <img src="assets/hero-id-terang.svg" width="100%" alt="SuriotaDesk: HP mengetuk PC kantor, jembatan oranye tumbuh ke komputer, lalu kursor muncul dan membuka folder di sana">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img alt="Rilis" src="https://img.shields.io/github/v/release/GifariKemal/SuriotaDesk?include_prereleases&label=rilis&color=1C5FA8&labelColor=12355B"></a>
  <a href="LICENSE"><img alt="Lisensi AGPL-3.0" src="https://img.shields.io/badge/lisensi-AGPL--3.0-1C5FA8?labelColor=12355B"></a>
  <a href="https://github.com/rustdesk/rustdesk"><img alt="Berbasis RustDesk 1.5.5" src="https://img.shields.io/badge/berbasis-RustDesk%201.5.5-F2643D?labelColor=12355B"></a>
  <img alt="Rust dan Flutter" src="https://img.shields.io/badge/dibuat%20dengan-Rust%20%2B%20Flutter-1C5FA8?labelColor=12355B">
</p>

<p align="center">
  <b>Bahasa Indonesia</b> | <a href="README.en.md">English</a> | <a href="STYLING.md">Panduan tampilan</a> | <a href="https://gifarikemal.github.io/SuriotaDesk/">Prototipe yang bisa diklik</a>
</p>

SuriotaDesk mengendalikan komputer dan HP dari jauh, lewat server milik sendiri. Mesinnya [RustDesk](https://github.com/rustdesk/rustdesk): Rust untuk inti, Flutter untuk tampilan. Repo ini menambahkan brand, jalur update sendiri, dan skrip pemasangan. Kami membuatnya untuk dipakai di PT Surya Inovasi Prioritas (SURIOTA), Batam, dan membukanya untuk siapa saja.

> [!NOTE]
> **Status: tahap awal.** Rilis yang ditandai *Pre-release* adalah hasil build otomatis dan belum teruji di banyak perangkat. Tampilan baru di prototipe belum masuk ke aplikasi. Lihat [apa yang sudah dan belum](#sudah-dan-belum).

## Unduh

<p>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-windows.svg" width="240" alt="Unduh untuk Windows x64, .exe"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-linux.svg" width="240" alt="Unduh untuk Linux x64, .deb"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-android.svg" width="240" alt="Unduh untuk Android universal, .apk"></a>
</p>

Ketiga tombol membuka halaman rilis. Pilih file sesuai perangkat:

| Perangkat | File | Catatan |
|---|---|---|
| Windows 10/11, Intel atau AMD | `rustdesk-<versi>-x86_64.exe` | bisa dijalankan tanpa dipasang |
| Windows ARM | `rustdesk-<versi>-aarch64.exe` | |
| Ubuntu dan Debian | `rustdesk-<versi>-x86_64.deb` atau `-aarch64.deb` | |
| Android | `suriotadesk-<versi>-universal.apk` | ada setelah rilis resmi terbit; jangan pasang APK bernama `rustdesk-` |

Nama file masih `rustdesk-` karena sistem build dan update bawaan mencarinya dengan nama itu.

> [!WARNING]
> File `.exe` belum punya sertifikat code signing, jadi Windows SmartScreen akan memperingatkan. Cocokkan SHA-256 file dengan yang tertulis di halaman rilis sebelum membukanya: `Get-FileHash .\nama-file.exe`

## Cara kerjanya

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/cara-kerja-id-gelap.svg">
  <img src="assets/cara-kerja-id-terang.svg" width="100%" alt="Perangkat mendaftarkan ID ke server, tersambung langsung, atau diteruskan lewat server bila jalur langsung tertutup">
</picture>

Server punya dua tugas. `hbbs` mencatat ID dan mempertemukan perangkat. `hbbr` meneruskan data kalau jaringan menutup jalur langsung. Isi sesi dienkripsi di antara kedua perangkat, jadi `hbbr` hanya meneruskan.

<details>
<summary><b>Urutan sambungan, langkah demi langkah</b></summary>

```mermaid
sequenceDiagram
    participant A as Perangkatmu
    participant S as Server (hbbs)
    participant R as Relay (hbbr)
    participant B as Komputer tujuan
    A->>S: daftar ID, kirim detak berkala
    B->>S: daftar ID, kirim detak berkala
    A->>S: mau ke ID milik B
    S->>B: ada yang mau tersambung
    alt Jalur langsung terbuka
        A->>B: sesi terenkripsi, langsung
    else Jaringan menutup jalur langsung
        A->>R: sesi terenkripsi
        R->>B: diteruskan apa adanya
    end
```

</details>

## Tampilannya

Klik gambar untuk membuka [prototipe](https://gifarikemal.github.io/SuriotaDesk/). Tombol Kendalikan, pencarian, dan mode gelapnya bisa dicoba.

<a href="https://gifarikemal.github.io/SuriotaDesk/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/layar-windows-gelap.png">
    <img src="assets/layar-windows-terang.png" width="100%" alt="Prototipe Windows: daftar perangkat dengan ROG dalam keadaan tersambung">
  </picture>
</a>

<p align="center">
  <img src="assets/layar-hp-1.png" width="23%" alt="Prototipe iPhone: daftar perangkat">
  <img src="assets/layar-hp-2.png" width="23%" alt="Prototipe iPhone: sedang mengendalikan komputer">
  <img src="assets/layar-hp-3.png" width="23%" alt="Prototipe Android: membagikan layar dengan izin terpisah">
  <img src="assets/layar-hp-4.png" width="23%" alt="Prototipe Android: permintaan masuk dari perangkat yang belum dikenal">
</p>

<details>
<summary><b>Layar lain: sesi remote dan kirim file</b></summary>
<br>
<img src="assets/layar-sesi.png" width="100%" alt="Prototipe Linux yang sedang mengendalikan komputer Windows">
<br><br>
<img src="assets/layar-file.png" width="100%" alt="Prototipe kirim file, 67 persen">
</details>

Ini rancangan. Yang sudah ada di aplikasi baru nama, ikon, logo, dan warna. Aturan warna, huruf, dan geraknya ada di [STYLING.md](STYLING.md).

## Yang bisa dilakukan

Semua fungsi ini berasal dari RustDesk:

| | |
|---|---|
| **Kendali jarak jauh** | layar, mouse, keyboard, clipboard, dan suara |
| **File** | kirim dan ambil dua arah |
| **Terminal** | shell komputer tujuan, tanpa membuka layarnya |
| **Tunnel TCP** | buka port jarak jauh di laptopmu, misalnya RDP atau database |
| **Akses tanpa operator** | password permanen untuk server dan mesin tanpa orang |
| **Nyalakan dari jauh** | Wake-on-LAN, bila perangkat tujuan mendukung |

### Bedanya dengan RustDesk

| | RustDesk resmi | SuriotaDesk |
|---|---|---|
| Nama, ikon, warna | RustDesk | SuriotaDesk |
| Sumber update | `api.rustdesk.com` | halaman rilis repo ini |
| Kunci penanda update Windows | milik RustDesk | milik SURIOTA |
| Update otomatis | pilihan | menyala sejak awal |
| ID aplikasi Android | `com.carriez.flutter_hbb` | `com.suriota.desk` |
| Target build | semua platform | Windows, Linux (`.deb`), Android |

Seluruh perubahannya ada di [`suriota.patch`](suriota.patch) dan [`prepare.py`](prepare.py), bisa dibaca dalam beberapa menit.

## Pakai server sendiri

> [!IMPORTANT]
> Tanpa pengaturan ini, aplikasi memakai server publik milik RustDesk. Kami tidak menyediakan server untuk umum.

**1. Buka port** di firewall server Linux:

| Port | Untuk |
|---|---|
| `21115/tcp` | uji jenis NAT |
| `21116/tcp` dan `21116/udp` | pendaftaran ID dan penyambungan |
| `21117/tcp` | relay |

Biarkan `21118` dan `21119` tertutup kalau tidak memakai klien web. Keduanya percaya pada header IP yang bisa dipalsukan.

**2. Jalankan servernya** dengan [`server/compose.yml`](server/compose.yml):

```bash
docker compose -f server/compose.yml up -d
docker compose -f server/compose.yml exec hbbs cat /root/id_ed25519.pub   # public key, dipakai di langkah 3
```

**3. Buat paket klien** berisi alamat dan key servermu:

```bash
uv run client/make_config.py server.contoh.com PUBLIC_KEY GifariKemal/SuriotaDesk
```

Hasilnya di `client/dist/`: pemasang Windows, pemasang Linux, dan QR untuk Android. Bagikan ke tim saja, karena siapa pun yang punya key bisa memakai relay-mu. Pemasang ini mengambil rilis resmi terbaru, jadi baru berjalan setelah rilis pertama terbit. Sebelum itu, hilangkan argumen terakhir untuk memakai klien RustDesk resmi.

**4. Periksa** dari komputer lain:

```bash
python server/check_server.py server.contoh.com PUBLIC_KEY --public
```

<details>
<summary><b>Mengisi alamat server lewat aplikasi, tanpa skrip</b></summary>

Buka Settings > Network > ID/Relay server. Isi **ID server** dengan alamat servermu dan **Key** dengan isi `id_ed25519.pub`. Kolom lain boleh kosong. Di Android, scan QR dari halaman Settings.

</details>

## Update

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/alur-update-id-gelap.svg">
  <img src="assets/alur-update-id-terang.svg" width="100%" alt="RustDesk rilis, dipasangi patch, dibangun GitHub Actions, dicek pemilik, lalu sampai ke perangkat">
</picture>

Rilis RustDesk baru dipasangi patch kita dan dibangun ulang. Tidak ada yang sampai ke perangkat sebelum pemilik mencobanya dan menekan terbit.

| Perangkat | Cara update sampai |
|---|---|
| Windows | otomatis, ditunda selama ada sesi. Metadata ditandatangani Ed25519 dan diperiksa aplikasi |
| Linux | timer harian dari pemasang di `client/`, ditunda selama ada sesi, SHA-256 diperiksa |
| Android | pemberitahuan di aplikasi, dipasang manual |

## Sudah dan belum

- [x] Nama, ikon, logo, dan warna di source
- [x] Server sendiri, diuji antara Windows dan Android memakai klien RustDesk resmi
- [x] Prototipe tampilan terang dan gelap
- [ ] Rilis pertama yang dicoba di Windows, Linux, dan Android
- [ ] Update otomatis dari repo ini dinyalakan
- [ ] Tata letak baru di kode Flutter
- [ ] Sertifikat code signing untuk Windows
- [ ] iPhone

## Isi repo

Branch `main` hanya berisi resep. Source lengkap yang sudah dipatch ada di **tag** dengan nomor versi yang sama dengan RustDesk, misalnya [`1.5.5`](https://github.com/GifariKemal/SuriotaDesk/tree/1.5.5).

```mermaid
flowchart LR
    U["rustdesk/rustdesk<br>tag 1.5.5"] --> P["prepare.py"]
    X["suriota.patch<br>kode"] --> P
    M["merek/<br>ikon dan logo"] --> P
    P --> T["tag 1.5.5<br>source lengkap"]
    T --> B["GitHub Actions<br>.exe .deb .apk"]
    B --> R["Pre-release"]
    R -->|"pemilik menerbitkan"| L["Rilis resmi"]
```

| Lokasi | Isi |
|---|---|
| [`suriota.patch`](suriota.patch) | perubahan kode terhadap RustDesk |
| [`prepare.py`](prepare.py) | mengambil RustDesk, memasang patch dan brand |
| [`merek/`](merek) | ikon, dengan susunan folder yang sama dengan source |
| [`publish/`](publish) | penanda tangan metadata update |
| [`server/`](server), [`client/`](client) | server sendiri dan pemasang klien |
| [`docs/`](docs) | situs prototipe |
| [`assets/`](assets) | gambar di halaman ini |

### Bangun sendiri

```bash
git clone https://github.com/GifariKemal/SuriotaDesk
cd SuriotaDesk
python prepare.py 1.5.5     # source siap di build/
```

Setelah itu ikuti [panduan build RustDesk](https://rustdesk.com/docs/en/dev/build/) dari folder `build/`. Cara termudah tanpa memasang apa pun: fork repo ini, ganti `repo` di `config.json`, lalu push tag. GitHub Actions yang membangunnya.

## Pertanyaan umum

<details>
<summary><b>Gratis?</b></summary>

Ya, tanpa batas waktu dan tanpa versi berbayar. Biayanya hanya server, kalau kamu memakai server sendiri.
</details>

<details>
<summary><b>Kenapa tidak memakai RustDesk langsung saja?</b></summary>

Untuk kebanyakan orang, RustDesk resmi pilihan yang tepat: pemasangnya bertanda tangan dan pemakainya jauh lebih banyak. SuriotaDesk masuk akal kalau kamu ingin contoh fork yang bisa ikut update upstream, atau ingin brand dan jalur update sendiri.
</details>

<details>
<summary><b>Apakah pemilik server bisa melihat layar saya?</b></summary>

Server relay meneruskan data yang dienkripsi antara dua perangkat. Pakai key server di semua klien, supaya klien bisa memastikan ia berbicara dengan perangkat yang benar. Pemilik server tetap tahu ID dan alamat IP mana yang saling tersambung.
</details>

<details>
<summary><b>Bisa mengendalikan HP Android?</b></summary>

Bisa. HP yang dikendalikan harus menyalakan layanan berbagi layar dan izin aksesibilitas. Android meminta izin rekam layar lagi tiap kali layanan dimulai.
</details>

<details>
<summary><b>Kenapa belum ada iPhone?</b></summary>

iOS tidak mengizinkan aplikasi mengendalikan layar iPhone dari luar. iPhone sebagai pengendali mungkin, tapi belum dibangun di repo ini.
</details>

## Ikut membantu

Laporan masalah dan saran paling membantu kami sekarang, terutama dari perangkat yang berbeda. Buka [issue](https://github.com/GifariKemal/SuriotaDesk/issues/new/choose), atau baca [CONTRIBUTING.md](CONTRIBUTING.md) dulu. Celah keamanan jangan lewat issue: ikuti [SECURITY.md](SECURITY.md).

> [!CAUTION]
> Pakai hanya di perangkat milikmu atau yang pemiliknya memberi izin. Menguasai komputer orang lain tanpa izin melanggar hukum.

## Lisensi dan asal-usul

SuriotaDesk adalah turunan [RustDesk](https://github.com/rustdesk/rustdesk), hak cipta Purslane Tech Pte. Ltd. dan para kontributornya, dengan perubahan oleh PT Surya Inovasi Prioritas (SURIOTA). Keduanya berlisensi [GNU AGPL-3.0](LICENSE): kalau kamu membagikan versi ubahanmu, sertakan source-nya. SuriotaDesk bukan produk resmi RustDesk dan tidak didukung oleh mereka.

Huruf [Plus Jakarta Sans](https://github.com/tokotype/PlusJakartaSans) oleh Tokotype, lisensi SIL OFL 1.1.
