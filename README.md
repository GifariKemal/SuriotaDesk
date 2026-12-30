<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-id-gelap.svg">
    <img src="assets/hero-id-terang.svg" width="100%" alt="SuriotaDesk: HP mengetuk PC kantor, jembatan oranye tumbuh ke komputer, lalu kursor muncul dan membuka folder di sana">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img alt="Rilis" src="https://img.shields.io/github/v/release/GifariKemal/SuriotaDesk?include_prereleases&label=versi&color=1C5FA8&labelColor=12355B"></a>
  <a href="LICENSE"><img alt="Lisensi AGPL-3.0" src="https://img.shields.io/badge/lisensi-AGPL--3.0-1C5FA8?labelColor=12355B"></a>
  <a href="https://github.com/rustdesk/rustdesk"><img alt="Berbasis RustDesk 1.5.5" src="https://img.shields.io/badge/berbasis-RustDesk%201.5.5-F2643D?labelColor=12355B"></a>
  <img alt="Rust dan Flutter" src="https://img.shields.io/badge/dibuat%20dengan-Rust%20%2B%20Flutter-1C5FA8?labelColor=12355B">
</p>

<p align="center">
  <b>Bahasa Indonesia</b> | <a href="README.en.md">English</a> | <a href="STYLING.md">Panduan tampilan</a> | <a href="https://gifarikemal.github.io/SuriotaDesk/">Prototipe yang bisa diklik</a>
</p>

<p align="center">
  <a href="#unduh"><img src="assets/menu-unduh-id.svg" height="42" alt="Unduh"></a>
  <a href="#cara-kerjanya"><img src="assets/menu-cara-id.svg" height="42" alt="Cara kerja"></a>
  <a href="#pakai-server-sendiri"><img src="assets/menu-server-id.svg" height="42" alt="Server sendiri"></a>
  <a href="#keamanan"><img src="assets/menu-aman-id.svg" height="42" alt="Keamanan"></a>
  <a href="#lisensi-dan-hak-cipta"><img src="assets/menu-lisensi-id.svg" height="42" alt="Lisensi"></a>
</p>

SuriotaDesk mengendalikan komputer dan HP dari jauh, lewat server milik sendiri. Mesinnya [RustDesk](https://github.com/rustdesk/rustdesk): Rust untuk inti, Flutter untuk tampilan. Repo ini menambahkan brand, jalur update sendiri, dan skrip pemasangan. Kami membuatnya untuk dipakai di PT Surya Inovasi Prioritas (SURIOTA), Batam, dan membukanya untuk siapa saja.

**Untuk siapa?** Tim IT yang ingin memegang servernya sendiri dan memasang klien ke banyak perangkat dengan satu skrip. Skrip server dan pemasang di repo ini sudah kami pakai. Aplikasi bermerek SuriotaDesk masih tahap awal. Kalau kamu hanya butuh remote desktop siap pakai, [RustDesk resmi](https://rustdesk.com) sudah cukup.

## Yang tersedia hari ini

| | Status |
|---|---|
| **Windows x64** | sudah rilis dan kami pakai. Teruji antar dua laptop: klik, scroll, ketik, dan clipboard ke dua arah |
| **Windows ARM dan Linux** | ikut dirilis, tapi hasil build otomatis ini belum kami uji |
| **Android** | sudah rilis. HP mengendalikan komputer: teruji. Layar HP dilihat dari komputer: teruji. HP dikendalikan dari komputer: belum kami uji di SuriotaDesk |
| **Server sendiri** | siap dipakai, sudah kami jalankan dengan klien SuriotaDesk dan RustDesk resmi |
| **Update otomatis** | aktif di Windows, teruji di x64. Di Linux lewat timer yang belum kami uji, di Android dipasang manual |
| **Tampilan baru** | layar utama di Windows sudah jadi. Bar sesi remote, kirim file, dan layar HP menyusul |
| **Sertifikat Windows, iPhone** | belum dijadwalkan |

## Unduh

<p>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-windows.svg" width="240" alt="Unduh untuk Windows x64, .exe"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-linux.svg" width="240" alt="Unduh untuk Linux x64, .deb"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-android.svg" width="240" alt="Unduh untuk Android universal, .apk"></a>
</p>

Tombol di atas membuka halaman rilis. Kalau file untuk perangkatmu belum terlihat, build-nya belum selesai.

| Perangkat | File | Catatan |
|---|---|---|
| Windows 10/11, Intel atau AMD | `rustdesk-<versi>-x86_64.exe` | bisa dijalankan tanpa dipasang. Pemasangan butuh `1.5.5-5` atau lebih baru; pakai `.exe`, karena `.msi` belum kami uji |
| Windows ARM | `rustdesk-<versi>-aarch64.exe` | |
| Ubuntu dan Debian | `rustdesk-<versi>-x86_64.deb` atau `-aarch64.deb` | |
| Android | `suriotadesk-<versi>-universal.apk` | jangan pasang APK bernama `rustdesk-` dari *Pre-release*, tanda tangannya hanya untuk uji |

Nama file masih `rustdesk-` karena sistem build dan update bawaan mencarinya dengan nama itu.

> [!WARNING]
> File `.exe` belum punya sertifikat code signing, jadi Windows SmartScreen akan memperingatkan. Cocokkan SHA-256 file dengan yang tertulis di halaman rilis sebelum membukanya: `Get-FileHash .\nama-file.exe`

### Coba dalam tiga langkah

1. Unduh dan buka aplikasinya di dua perangkat. Di Ubuntu atau Debian: `sudo apt install ./rustdesk-<versi>-x86_64.deb`
2. Di komputer yang akan dikendalikan, catat **ID** dan **password sekali pakai** di jendela utamanya.
3. Di perangkat lain, ketik ID itu, tekan sambungkan, lalu masukkan password.

Tanpa pengaturan tambahan, sambungan ini lewat server publik RustDesk. Untuk memakai server sendiri, lanjut ke [Pakai server sendiri](#pakai-server-sendiri).

## Cara kerjanya

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/cara-kerja-id-gelap.svg">
    <img src="assets/cara-kerja-id-terang.svg" width="640" alt="Perangkat mendaftarkan ID ke server, tersambung langsung, atau diteruskan lewat server bila jalur langsung tertutup">
  </picture>
</p>

Server punya dua tugas. `hbbs` mencatat ID dan mempertemukan perangkat. `hbbr` meneruskan data kalau jaringan menutup jalur langsung. Isi sesi dienkripsi di antara kedua perangkat, jadi `hbbr` hanya meneruskan.

<details>
<summary><b>Urutan sambungan, langkah demi langkah</b></summary>

1. **Mendaftar.** Kedua perangkat mengirim ID ke `hbbs`, lalu memberi kabar berkala.
2. **Mencari.** Perangkatmu meminta ID tujuan. `hbbs` memberi tahu komputer tujuan bahwa ada yang ingin tersambung.
3. **Mencoba jalur langsung.** Kedua perangkat membuka sambungan ke satu sama lain. Kalau berhasil, server tidak lagi dilewati.
4. **Memakai relay.** Kalau jaringan menutup jalur langsung, keduanya tersambung ke `hbbr`, yang meneruskan data terenkripsi apa adanya.
5. **Memeriksa izin.** Komputer tujuan meminta password atau persetujuan orang di depannya. Setelah itu layar baru dikirim.

</details>

## Pakai server sendiri

> [!IMPORTANT]
> Tanpa server sendiri, aplikasi memakai server publik milik RustDesk. Kami tidak menyediakan server untuk umum.

**Yang dibutuhkan:** satu server Linux dengan IP publik dan Docker Compose, serta [uv](https://docs.astral.sh/uv/) dan Python 3 di laptopmu. Ambil repo ini **di server dan di laptop**, lalu jalankan semua perintah dari foldernya:

```bash
git clone https://github.com/GifariKemal/SuriotaDesk
cd SuriotaDesk
```

**1. Di server: buka port** di firewall:

| Port | Untuk |
|---|---|
| `21115/tcp` | uji jenis NAT |
| `21116/tcp` dan `21116/udp` | pendaftaran ID dan penyambungan |
| `21117/tcp` | relay |

Biarkan `21118` dan `21119` tertutup kalau tidak memakai klien web. Keduanya percaya pada header IP yang bisa dipalsukan.

**2. Di server: jalankan**, lalu catat public key-nya. Key muncul di log setelah tulisan `Key:`.

```bash
docker compose -f server/compose.yml up -d
docker compose -f server/compose.yml logs hbbs | grep "Key:"
```

**3. Di laptop: periksa.** Semua baris harus diawali `OK`. Opsi `--public` ikut memastikan port `21118` dan `21119` tertutup.

```bash
python server/check_server.py server.contoh.com PUBLIC_KEY --public
```

**4. Di laptop: buat paket klien** berisi alamat dan key servermu:

```bash
uv run client/make_config.py server.contoh.com PUBLIC_KEY GifariKemal/SuriotaDesk
```

Tanpa `GifariKemal/SuriotaDesk` di akhir, paketnya memasang **klien RustDesk resmi**.

**5. Di tiap perangkat: pasang.** Salin file dari `client/dist/` di laptop ke perangkatnya:

| Perangkat | Cara |
|---|---|
| Windows | PowerShell sebagai admin: `powershell -ExecutionPolicy Bypass -File install-windows.ps1` |
| Ubuntu, Debian | `sudo bash install-linux.sh` |
| Android | pasang `suriotadesk-<versi>-universal.apk` dari [rilis terbaru](https://github.com/GifariKemal/SuriotaDesk/releases/latest), buka Settings, ketuk ikon QR, lalu scan `android-qr.png` dari layar laptop |

Untuk mesin tanpa operator, tambahkan `-Unattended` di Windows atau `--unattended` di Linux. Password acaknya ditampilkan sekali saja.

> [!TIP]
> Bagikan `client/dist/` ke tim saja, karena siapa pun yang punya key bisa memakai relay-mu.

<details>
<summary><b>Mengisi alamat server lewat aplikasi, tanpa skrip</b></summary>

Buka Settings > Network > ID/Relay server. Isi **ID server** dengan alamat servermu dan **Key** dengan public key dari langkah 2. Kolom lain boleh kosong.

</details>

<details>
<summary><b>Key bocor, atau server perlu diperbarui</b></summary>

- **Ganti key:** hentikan server, hapus `id_ed25519` dan `id_ed25519.pub` dari volume `rustdesk-data`, lalu jalankan lagi. Server membuat key baru, dan semua klien harus dipasangi key itu.
- **Perbarui server:** ganti versi image di `server/compose.yml`, lalu jalankan `docker compose -f server/compose.yml up -d`. ID dan key tetap, karena tersimpan di volume.
- **Cadangkan volume itu.** Kalau key hilang, semua klien harus diatur ulang.

</details>

## Keamanan

- **Isi sesi terenkripsi** di antara dua perangkat. Relay hanya meneruskan data yang tidak bisa dibacanya.
- **Pasang key server di semua klien.** Dengan key itu klien bisa memastikan ia berbicara dengan perangkat yang benar.
- **Pemilik server tetap melihat** ID dan alamat IP mana yang saling tersambung.
- **File Windows belum bersertifikat.** SHA-256 tiap file ada di halaman rilis, dan [log pembuatannya](https://github.com/GifariKemal/SuriotaDesk/actions) terbuka.
- **Siapa yang mengelola:** PT Surya Inovasi Prioritas (SURIOTA), Batam, [suriota.com](https://suriota.com). Repo ini ada di akun GitHub pengelolanya, dan kunci penanda update dipegang SURIOTA.

## Yang bisa dilakukan

Semua fungsi ini berasal dari RustDesk:

- **Kendali jarak jauh:** layar, mouse, keyboard, clipboard, dan suara
- **File:** kirim dan ambil dua arah
- **Terminal:** shell komputer tujuan, tanpa membuka layarnya
- **Tunnel TCP:** buka port jarak jauh di laptopmu, misalnya RDP atau database
- **Akses tanpa operator:** password permanen untuk server dan mesin tanpa orang
- **Nyalakan dari jauh:** Wake-on-LAN, bila perangkat tujuan mendukung

### Bedanya dengan RustDesk

| | RustDesk resmi | SuriotaDesk |
|---|---|---|
| Nama, ikon, warna | RustDesk | SuriotaDesk |
| Sumber update | `api.rustdesk.com` | halaman rilis repo ini |
| Kunci penanda update Windows | milik RustDesk | milik SURIOTA |
| Update otomatis | pilihan pemakai | menyala sejak awal |
| ID aplikasi Android | `com.carriez.flutter_hbb` | `com.suriota.desk` |
| Target build | semua platform | Windows, Linux (`.deb`), Android |

Seluruh perubahannya ada di [`suriota.patch`](suriota.patch), [`prepare.py`](prepare.py), dan folder [`tampilan`](tampilan).

## Tampilan

**Ini aplikasinya, bukan rancangan.** Diambil dari rilis `1.5.5-2` di Windows. ID, password, dan nama perangkatnya diganti contoh.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/aplikasi-windows-gelap.png">
  <img src="assets/aplikasi-windows-terang.png" width="100%" alt="SuriotaDesk di Windows: ID dan password perangkat ini di kiri, lima perangkat di kanan, satu di antaranya online">
</picture>

### Arah berikutnya

**Yang di bawah ini belum ada di aplikasi.** Gambarnya rancangan yang sedang kami tuju. Klik untuk membuka [prototipenya](https://gifarikemal.github.io/SuriotaDesk/): tombol Kendalikan, pencarian, dan mode gelapnya bisa dicoba.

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

Dari kiri: daftar perangkat, mengendalikan komputer, membagikan layar HP, dan permintaan masuk dari perangkat yang belum dikenal.

<details>
<summary><b>Layar lain: sesi remote dan kirim file</b></summary>
<br>
<img src="assets/layar-sesi.png" width="100%" alt="Prototipe Linux yang sedang mengendalikan komputer Windows">
<br><br>
<img src="assets/layar-file.png" width="100%" alt="Prototipe kirim file, 67 persen">
</details>

### Terang dan gelap

Tiap layar dirancang untuk kedua mode, dan kontras teksnya di atas standar WCAG AA. Gambar di halaman ini juga ikut mode GitHub-mu.

<p align="center">
  <a href="https://gifarikemal.github.io/SuriotaDesk/"><img src="assets/mode-id.svg" width="680" alt="Jendela SuriotaDesk berganti dari mode terang ke mode gelap"></a>
</p>

Aturan warna, huruf, dan geraknya ada di [STYLING.md](STYLING.md).

## Update

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/alur-update-id-gelap.svg">
    <img src="assets/alur-update-id-terang.svg" width="640" alt="RustDesk rilis, dipasangi patch, dibangun GitHub Actions, dicek pemilik, lalu sampai ke perangkat">
  </picture>
</p>

**Aktif sejak `1.5.5-5`.** Rilis RustDesk baru dipasangi patch kita dan dibangun ulang. Update baru dikirim ke perangkat setelah pemilik mencobanya dan menekan terbit. File *Pre-release* sudah bisa diunduh sebelum pemeriksaan itu.

| Perangkat | Cara update sampai |
|---|---|
| Windows | otomatis, ditunda selama ada sesi. Metadata ditandatangani Ed25519 dan diperiksa aplikasi |
| Linux | timer harian dari pemasang di `client/`, ditunda selama ada sesi, SHA-256 diperiksa |
| Android | pemberitahuan di aplikasi, dipasang manual |

## Pertanyaan umum

<details>
<summary><b>Gratis?</b></summary>

Ya, tanpa batas waktu dan tanpa versi berbayar. Biayanya hanya server, kalau kamu memakai server sendiri.
</details>

<details>
<summary><b>Bisa mengendalikan HP Android?</b></summary>

Bisa. HP yang dikendalikan harus menyalakan layanan berbagi layar dan izin aksesibilitas. Android meminta izin rekam layar lagi tiap kali layanan dimulai.

> [!WARNING]
> **Jangan nyalakan di HP yang berisi aplikasi bank.** Selama izin aksesibilitas menyala, aplikasi bank bisa memblokir dirinya, dan siapa pun yang punya ID serta password HP itu bisa melihat dan mengetuk layarnya. Kalau terlanjur, matikan di Settings > Accessibility. Mengendalikan komputer *dari* HP tidak membutuhkan izin ini.
</details>

<details>
<summary><b>Kenapa belum ada iPhone?</b></summary>

iOS tidak mengizinkan aplikasi mengendalikan layar iPhone dari luar. iPhone sebagai pengendali mungkin, tapi belum dibangun di repo ini.
</details>

## Untuk developer

Branch `main` berisi patch, ikon, dan skrip, **bukan source aplikasinya**. Source lengkap ada di **tag** dengan nomor versi yang sama dengan RustDesk, misalnya [`1.5.5`](https://github.com/GifariKemal/SuriotaDesk/tree/1.5.5).

<details>
<summary><b>Isi repo dan alur build</b></summary>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/alur-build-id-gelap.svg">
    <img src="assets/alur-build-id-terang.svg" width="600" alt="Source RustDesk ditambah patch dan ikon, menjadi tag, dibangun GitHub Actions, lalu dirilis">
  </picture>
</p>

| Lokasi | Isi |
|---|---|
| [`suriota.patch`](suriota.patch) | perubahan kode terhadap RustDesk |
| [`prepare.py`](prepare.py) | mengambil RustDesk, memasang patch dan brand |
| [`config.json`](config.json) | alamat repo rilis dan public key update |
| [`setup_github.py`](setup_github.py) | menyiapkan kunci dan repo rilis untuk fork baru |
| [`merek/`](merek) | ikon, dengan susunan folder yang sama dengan source |
| [`publish/`](publish) | penanda tangan metadata update |
| [`server/`](server), [`client/`](client) | server sendiri dan pemasang klien |
| [`docs/`](docs) | situs prototipe |
| [`assets/`](assets) | gambar di halaman ini |

</details>

<details>
<summary><b>Membangun aplikasinya</b></summary>

```bash
python prepare.py 1.5.5     # source lengkap di build/
```

Lanjutkan dengan [panduan build RustDesk](https://rustdesk.com/docs/en/dev/build/) dari folder `build/`.

Tidak mau memasang alat build? Buat repo sendiri, isi `repo` di `config.json`, jalankan `prepare.py`, lalu push hasilnya sebagai tag. GitHub Actions di repo itu yang membangunnya.

</details>

## Ikut membantu

Laporan masalah dan saran paling membantu kami sekarang, terutama dari perangkat yang berbeda. Buka [issue](https://github.com/GifariKemal/SuriotaDesk/issues/new/choose), atau baca [CONTRIBUTING.md](CONTRIBUTING.md) dulu. Celah keamanan jangan lewat issue: ikuti [SECURITY.md](SECURITY.md).

> [!CAUTION]
> Pakai hanya di perangkat milikmu atau yang pemiliknya memberi izin. Menguasai komputer orang lain tanpa izin melanggar hukum.

## Lisensi dan hak cipta

SuriotaDesk adalah turunan [RustDesk](https://github.com/rustdesk/rustdesk) dan memakai lisensi yang sama, [GNU AGPL-3.0](LICENSE).

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/lisensi-id-gelap.svg">
    <img src="assets/lisensi-id-terang.svg" width="640" alt="Boleh dipakai gratis, diubah, dan dibagikan. Wajib menyertakan source versi ubahan serta mempertahankan hak cipta dan lisensi. Tidak termasuk nama dan emblem SuriotaDesk, dan tidak ada garansi">
  </picture>
</p>

| Bagian | Hak cipta | Lisensi |
|---|---|---|
| Aplikasi, protokol, dan skrip di `publish/` | Purslane Tech Pte. Ltd. dan [kontributor RustDesk](https://github.com/rustdesk/rustdesk/graphs/contributors) | [AGPL-3.0](LICENSE) |
| Patch, skrip lain, dan dokumentasi di repo ini | (c) 2026 PT Surya Inovasi Prioritas (SURIOTA) | [AGPL-3.0](LICENSE) |
| Nama dan emblem SuriotaDesk | (c) 2026 PT Surya Inovasi Prioritas (SURIOTA) | tidak ikut dilisensikan |
| Server `hbbs` dan `hbbr` | Purslane Tech Pte. Ltd. dan [kontributornya](https://github.com/rustdesk/rustdesk-server) | [AGPL-3.0](https://github.com/rustdesk/rustdesk-server/blob/master/LICENSE), diunduh terpisah |
| Huruf Plus Jakarta Sans | [Tokotype](https://github.com/tokotype/PlusJakartaSans) | [SIL OFL 1.1](https://openfontlicense.org) |
| Huruf JetBrains Mono, di situs prototipe | [JetBrains](https://github.com/JetBrains/JetBrainsMono) | [SIL OFL 1.1](https://openfontlicense.org) |
| Library pihak ketiga | pemiliknya masing-masing | tercatat di `rustdesk.sbom.json` pada [halaman rilis](https://github.com/GifariKemal/SuriotaDesk/releases) |

<details>
<summary><b>Kalau kamu ingin membagikan versi ubahanmu</b></summary>

1. Sertakan source lengkapnya, atau tautan ke sana, bersama file yang kamu bagikan.
2. Pakai lisensi AGPL-3.0 juga, dan biarkan pemberitahuan hak cipta yang sudah ada.
3. Tulis bahwa kamu mengubahnya dan kapan.
4. Kalau orang lain memakai versimu lewat jaringan, mereka juga berhak mendapat source-nya (pasal 13).
5. Ganti nama dan emblemnya dengan milikmu. Menyebut "berbasis SuriotaDesk" boleh.

Memakainya di dalam perusahaan tanpa membagikannya tidak mewajibkan kamu membuka source. Ringkasan ini bukan nasihat hukum, yang berlaku adalah teks [LICENSE](LICENSE).

</details>

RustDesk adalah nama milik pemiliknya. SuriotaDesk bukan produk resmi RustDesk dan tidak didukung oleh mereka.

---

<p align="center">
  <a href="https://gifarikemal.github.io/SuriotaDesk/"><img src="docs/jembatan/svg/ikon.svg" width="56" alt="Emblem SuriotaDesk"></a>
</p>
<p align="center">
  <a href="https://suriota.com">suriota.com</a> |
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases">Rilis</a> |
  <a href="STYLING.md">Panduan tampilan</a> |
  <a href="CONTRIBUTING.md">Ikut membantu</a> |
  <a href="SECURITY.md">Lapor celah keamanan</a> |
  <a href="LICENSE">Lisensi</a>
</p>
<p align="center"><sub>Hak cipta (c) 2026 PT Surya Inovasi Prioritas (SURIOTA), Batam, Indonesia. Berbasis RustDesk, hak cipta Purslane Tech Pte. Ltd.</sub></p>
