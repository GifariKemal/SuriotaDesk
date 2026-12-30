# Ikut membantu / Contributing

## Bahasa Indonesia

**Laporan masalah** paling berguna kalau menyebut versi, jenis perangkat, dan langkah mengulanginya. Jangan tulis password, ID perangkat, atau alamat server.

**Perubahan kode.** Branch `main` tidak berisi source RustDesk, hanya resepnya:

1. `python prepare.py 1.5.5` membuat source lengkap di `build/`.
2. Ubah dan coba di `build/`.
3. Pindahkan perubahannya ke `suriota.patch`. Buat sekecil mungkin, karena tiap baris harus ikut dirawat di setiap rilis RustDesk.
4. Hapus `build/`, jalankan `prepare.py` lagi, dan pastikan selesai tanpa error.
5. Kirim pull request yang menjelaskan masalah yang diselesaikan.

Perbaikan yang berguna untuk semua pemakai RustDesk sebaiknya dikirim ke [RustDesk](https://github.com/rustdesk/rustdesk). Kita ikut mendapatkannya di rilis berikutnya.

**Tampilan** mengikuti [STYLING.md](STYLING.md).

## English

**Bug reports** help most when they name the version, the device type and the steps to reproduce. Leave out passwords, device IDs and server addresses.

**Code changes.** The `main` branch holds the recipe, not the RustDesk source:

1. `python prepare.py 1.5.5` creates the full source in `build/`.
2. Edit and test in `build/`.
3. Move the change into `suriota.patch`. Keep it small: every line has to be maintained across RustDesk releases.
4. Delete `build/`, run `prepare.py` again and make sure it finishes without errors.
5. Open a pull request that explains the problem it solves.

Fixes that help every RustDesk user belong in [RustDesk](https://github.com/rustdesk/rustdesk). We receive them with the next release.

**Visual changes** follow [STYLING.md](STYLING.md).

By contributing you agree to license your work under [AGPL-3.0](LICENSE).
