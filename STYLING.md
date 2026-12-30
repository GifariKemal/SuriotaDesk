# Panduan tampilan SuriotaDesk

[README](README.md) | [Prototipe](https://gifarikemal.github.io/SuriotaDesk/) | *English summary at the [end](#in-english)*

Satu gagasan menentukan semuanya: **dua layar dan jembatan di antaranya**. Batam tumbuh karena pulau-pulaunya disambung Jembatan Barelang. Aplikasi ini melakukan hal yang sama untuk komputer.

**Isi:** [Emblem](#emblem), [Warna](#warna), [Huruf](#huruf), [Status](#status-sambungan), [Bentuk dan jarak](#bentuk-dan-jarak), [Gerak](#gerak), [Kata-kata](#kata-kata), [Akses untuk semua](#akses-untuk-semua), [Gambar di GitHub](#gambar-di-github), [Mengubahnya](#mengubahnya)

## Emblem

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/emblem-gelap.svg">
    <img src="assets/emblem-terang.svg" width="600" alt="Emblem dibangun: layar kecil, jembatan, layar besar, lalu kursor">
  </picture>
</p>

Ukuran di gambar memakai kanvas 512 x 512 dengan sudut ubin 118.

| Boleh | Jangan |
|---|---|
| Pakai di atas ubin biru Ombak, putih, atau hitam | Ganti warna jembatan |
| Beri ruang kosong di sekelilingnya, minimal selebar layar kecil | Putar, balik, atau miringkan |
| Pakai versi satu warna untuk cetak dan stempel | Tambah bayangan, garis tepi, atau gradasi |
| Pakai file khusus untuk 16 sampai 48 pixel | Kecilkan file besar sampai kursornya hilang |

Nama merek ditulis satu kata: **Suriota** ExtraBold, Desk SemiBold. Di kalimat biasa tulis `SuriotaDesk`, tanpa spasi.

## Warna

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/warna-gelap.svg">
    <img src="assets/warna-terang.svg" width="600" alt="Laut 12355B, Ombak 1C5FA8, Senja F2643D, Fajar FF8A5C, Malam 0C1826">
  </picture>
</p>

Aturan terpenting: **oranye hanya untuk sambungan**. Kalau ada oranye di layar, artinya ada jembatan. Karena itu oranye tidak dipakai untuk tombol, peringatan, atau hiasan.

Alasannya sederhana. Biru membuat aplikasi yang memegang komputermu terasa tenang. Satu titik hangat menunjukkan ke mana mata harus melihat saat menyambung.

<details>
<summary><b>Semua token warna aplikasi, dengan kontras terhadap latarnya</b></summary>

| Token | Peran | Terang | Kontras | Gelap | Kontras |
|---|---|---|---:|---|---:|
| `bg` | latar utama | `#FFFFFF` | | `#0C1826` | |
| `sub` | latar kedua | `#F5F8FC` | | `#122133` | |
| `tint` | baris aktif, tombol biasa | `#E8F0F9` | | `#1B344F` | |
| `ink` | teks utama | `#0F2A47` | 14,6 | `#EDF3F9` | 16,0 |
| `soft` | keterangan | `#40566D` | 7,6 | `#B1C2D3` | 9,8 |
| `p` | tombol utama | `#1C5FA8` | 6,5 | `#8FC1F5` | 9,5 |
| `con` | sambungan | `#F2643D` | 3,2 | `#FF8A5C` | 7,7 |
| `ok` | online, tersambung | `#1B7F45` | 5,0 | `#62D394` | 9,6 |
| `bad` | gagal | `#B3261E` | 6,5 | `#FF9A92` | 8,8 |

Standar WCAG AA meminta 4,5 untuk teks dan 3 untuk gambar. `con` di mode terang hanya 3,2, jadi tidak boleh dipakai untuk teks.

Di emblem, kontras jembatan ke ubin biru 2,8. Bentuknya tetap terbaca karena kedua layar putih dan garisnya tebal, tapi jangan mengandalkan warna itu untuk informasi lain.

</details>

### Terang dan gelap

<p align="center"><img src="assets/mode-id.svg" width="640" alt="Jendela SuriotaDesk berganti dari mode terang ke mode gelap"></p>

Mode gelap bukan warna terang yang dibalik. Latarnya biru tua, bukan hitam, supaya teks putih tidak silau. Tombol utama menjadi biru muda dengan teks gelap, dan jembatan memakai Fajar yang lebih terang.

## Huruf

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/huruf-gelap.svg">
    <img src="assets/huruf-terang.svg" width="600" alt="Plus Jakarta Sans ExtraBold untuk judul, SemiBold untuk tombol dan nama, Medium untuk keterangan">
  </picture>
</p>

**Plus Jakarta Sans**, dibuat studio Indonesia Tokotype, lisensi OFL.

| Dipakai untuk | Ukuran | Tebal |
|---|---:|---:|
| ID perangkat sendiri | 26 | 700 |
| Judul halaman HP | 26 | 800 |
| Nama perangkat | 15 sampai 16 | 600 |
| Tombol | 14 sampai 16 | 600 |
| Keterangan | 13 sampai 14 | 400 |
| Paling kecil | 12 | 400 |

- Angka selebar sama (`tabular-nums`), supaya ID mudah dibandingkan antar baris. ID ditulis per tiga angka: `482 160 735`.
- **Password dan perintah memakai JetBrains Mono tanpa ligature.** Plus Jakarta Sans mengubah `x` di sebelah angka menjadi tanda kali, sehingga `p4x` terbaca salah.

## Status sambungan

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/status-gelap.svg">
    <img src="assets/status-terang.svg" width="600" alt="Online, menyambung, menunggu gambar, tersambung, dan offline">
  </picture>
</p>

- Status selalu punya kata dan bentuk, tidak hanya warna. Offline memakai lingkaran kosong.
- Selama menyambung, tinggi baris dan posisi tombol tidak berubah, supaya tidak salah klik.
- Tiap keadaan punya satu tombol yang paling masuk akal. Perangkat mati menawarkan Nyalakan, bukan pesan galat saja.

## Bentuk dan jarak

| | Nilai |
|---|---|
| Sudut tombol dan kotak isian | 8 |
| Sudut ikon perangkat dan aksi kecil | 9 sampai 10 |
| Sudut kartu dan panel | 12 sampai 14 |
| Tinggi tombol desktop | 40, utama 44 |
| Tinggi tombol HP | 44 sampai 50 |
| Tinggi baris perangkat | 64 |
| Kelipatan jarak | 4 |

Bayangan hanya untuk jendela yang mengambang. Daftar dipisah garis tipis, bukan kartu bertumpuk.

## Gerak

Gerak dipakai kalau menjelaskan sesuatu. Jembatan tumbuh karena sambungan sedang dibuat.

| Gerak | Lama | Lengkung |
|---|---|---|
| Jembatan tumbuh | 1 detik | `cubic-bezier(.16, 1, .3, 1)` |
| Pindah tema, membuka menu | tanpa animasi | |
| Animasi berulang di dokumentasi | 9 sampai 15 detik | jeda di akhir supaya sempat dibaca |

Kalau perangkat meminta gerakan dikurangi (`prefers-reduced-motion`), semua animasi mati dan langsung menampilkan keadaan akhir.

## Kata-kata

Pakai bahasa yang dipakai orang ke rekan kerjanya. Sebut apa yang terjadi, lalu apa yang bisa dilakukan.

| Tulis | Bukan |
|---|---|
| Mati atau tanpa internet | Koneksi gagal (error 10061) |
| ID atau nama itu tidak ditemukan. Periksa angkanya di perangkat tujuan. | Invalid ID |
| Belum pernah tersambung. Tolak kalau kamu tidak mengenalnya. | Apakah Anda yakin? |
| Hentikan berbagi | OK |

Di layar permintaan masuk, tombol Tolak dan Izinkan dibuat sama kuat. Menonjolkan Izinkan akan mendorong orang menekannya tanpa membaca.

## Akses untuk semua

- [x] Kontras teks minimal 4,5 di kedua mode
- [x] Semua tombol prototipe bisa dicapai dengan keyboard, dan fokusnya terlihat
- [x] Status tidak hanya dibedakan warna
- [x] Halaman prototipe tidak bergeser ke samping di lebar 390 pixel
- [ ] Diuji dengan pembaca layar
- [ ] Diterapkan di aplikasi Flutter

## Gambar di GitHub

GitHub menampilkan SVG sebagai gambar biasa. CSS di dalamnya jalan, tapi script dan font luar tidak. Aturan kami:

1. Semua teks di gambar diubah menjadi bentuk vektor, jadi tampil sama di semua perangkat dan tajam di layar Retina.
2. Tiap gambar punya versi terang dan gelap, dipilih lewat `<picture>`.
3. Tiap gambar punya `alt` yang menceritakan isinya.
4. Keadaan tanpa animasi adalah keadaan akhir, sehingga gambarnya tetap lengkap.
5. Satu file SVG di bawah 40 KB.
6. Kanvas selebar 760 dengan teks minimal 21, supaya terbaca di HP. Hero 960.
7. Diagram dibuat sebagai SVG, bukan Mermaid. Aplikasi GitHub di HP hanya menampilkan kode Mermaid.

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/status-gelap.svg">
  <img src="assets/status-terang.svg" width="100%" alt="Isi gambar dalam satu kalimat">
</picture>
```

## Mengubahnya

Ikon di [`merek/`](merek) mengikuti susunan folder source RustDesk. `prepare.py` menyalinnya, lalu mengganti warna di `flutter/lib/common.dart`. RustDesk memakai satu warna aksen untuk mode terang dan gelap, jadi aksen di kode adalah `#2F74B8`, di antara Ombak dan versi gelapnya.

Mau membuat fork dengan brand sendiri? Ganti isi `merek/` dengan ikonmu, nama di `suriota.patch`, dan `repo` di `config.json`. Nama dan emblem SuriotaDesk jangan dipakai untuk produk lain.

## In English

One idea drives the design: two screens and the bridge between them. Batam's islands are joined by the Barelang bridge, and this app does the same for computers.

- **Orange means connection.** It never appears on buttons, warnings or decoration.
- **Every status has a word and a shape**, never color alone.
- **Rows never change height** while connecting, so buttons stay under the pointer.
- **Motion explains.** The bridge grows because a connection is being made. With `prefers-reduced-motion`, images show the final state.
- **Passwords use JetBrains Mono without ligatures**, because Plus Jakarta Sans turns an `x` next to a digit into a multiplication sign.
- **Accept and decline carry equal weight** on the incoming request screen, so nobody is nudged into granting access.

Forking? Replace the files in `merek/`, the name in `suriota.patch` and `repo` in `config.json`. Please do not use the SuriotaDesk name or emblem for another product.
