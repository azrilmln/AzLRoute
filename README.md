<p align="center"><img src="assets/azlroute.svg" width="64" alt=""></p>
<h1 align="center">AzLRoute Full</h1>
<p align="center">Satu alamat lokal untuk model, agen, dan rute cadangan Anda.</p>
<p align="center"><a href="https://azrilmln.github.io/AzLRoute/"><strong>Unduh aplikasi</strong></a> &nbsp; · &nbsp; <a href="https://azrilmln.github.io/AzLRoute/watch.html">Tonton demo 1:45</a> &nbsp; · &nbsp; <a href="#first-request">Mulai di sini</a></p>

[![Animasi AzLRoute beralih dari model utama ke cadangan saat menerima 429. Klik untuk memutar film.](assets/hero.webp)](https://azrilmln.github.io/AzLRoute/watch.html)

<p align="center">Klik animasi untuk menonton dengan suara dan subtitle Indonesia. <a href="https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/AzLRoute-V28-EN-ID.mp4">Unduh Full HD</a></p>

## Pasang

Siapkan akun GitHub dan koneksi internet. Hentikan AzLRoute versi sebelumnya dengan **Ctrl+C** sebelum memasang. Gunakan satu komputer untuk paket Free. Penyedia model menentukan kuota, masa berlaku, dan persyaratan API key masing-masing.

### Windows x64

Buka **Command Prompt** dan tempel satu baris berikut. Instalasi pertama mengunduh sekitar 810 MB.

~~~cmd
curl.exe -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/install.cmd -o "%TEMP%\azl-full.cmd" && call "%TEMP%\azl-full.cmd" && "%LOCALAPPDATA%\AzLRoute\bin\azlway.exe"
~~~

Untuk membuka kembali, ketik `azlway` di CMD baru.

### Linux dan macOS

Pasang [Node.js 24 LTS](https://nodejs.org/) dan curl. Jalankan di Terminal tanpa sudo.

~~~sh
curl -fsSL https://github.com/azrilmln/AzLRoute/releases/download/v1.3.4/install.sh -o azl-install.sh && sh azl-install.sh && "$HOME/.local/bin/azlway"
~~~

Buat frasa sandi lokal minimal 10 karakter. Simpan dengan aman untuk membuka kunci perangkat saat menjalankan `~/.local/bin/azlway`. Jika perintah `azlway` tidak ditemukan, gunakan alamat lengkap tersebut untuk semua contoh.

### Masuk

1. Ikuti halaman GitHub di browser komputer yang menjalankan AzLRoute. Jika browser tidak terbuka otomatis, ikuti tautan di terminal.
2. Kembali ke terminal dan tunggu server siap. Biarkan terminal terbuka selama menggunakan aplikasi.
3. Buka [Workbench](http://127.0.0.1:20130/azlroute.html). Buat kata sandi dashboard lokal dan simpan. Kata sandi ini terpisah dari akun GitHub dan kunci provider.

![Panduan memulai di dashboard AzLRoute](assets/dashboard.png)

## First request

1. Buka **Providers** di dashboard. Pilih penyedia, sambungkan akun melalui OAuth atau masukkan API key penyedia sesuai petunjuk.
2. Buka katalog model gratis di Workbench. Periksa keterangan kuota, pilih model dari provider yang sudah tersambung, lalu salin ID lengkapnya.
3. Di **Playground**, pilih model tadi. Coba pesan singkat seperti *Jelaskan fungsi git status dalam satu kalimat*.
4. Setelah berhasil, buat API key lokal untuk agen Anda di **Endpoint**. Simpan kunci secara privat. Gunakan kunci AzLRoute untuk agen, bukan kunci provider.

![Contoh model dan jenis kuota](assets/free-models.png)

### Sambungkan agen

| Aplikasi | Pengaturan |
| --- | --- |
| OpenCode, Codex, atau klien OpenAI-compatible | Pilih provider kustom yang mendukung format API klien Anda. Isi Base URL dengan `http://127.0.0.1:20130/v1`, API key lokal dan ID model. |
| Claude Code | Isi `ANTHROPIC_BASE_URL` dengan `http://127.0.0.1:20130` dan `ANTHROPIC_API_KEY` dengan kunci lokal. Pilih model yang mendukung Messages. |
| Klien Anthropic Messages | Gunakan `POST /v1/messages` dengan header `x-api-key` dan `anthropic-version: 2023-06-01`. |

Jika agen memerlukan protokol khusus, cek menu **Endpoint** dan petunjuk masing-masing klien. Dukungan alat, gambar, video, dan panjang konteks mengikuti kemampuan model yang dipilih.

[![Agen berbagi pekerjaan melalui A2A](assets/agents.webp)](https://azrilmln.github.io/AzLRoute/watch.html)

### Siapkan model cadangan

Buka **Combos**, pilih model utama dan tambahkan satu atau lebih model cadangan. Pilih strategi fallback, simpan, lalu gunakan **ID combo** sebagai nama model di agen. Uji setiap model di Playground terlebih dahulu. Jika model utama terkena batas permintaan, router dapat mencoba cadangan yang tersedia.

![Ilustrasi route](assets/fallback.svg)

### Percakapan panjang

[![Animasi pemadatan konteks](assets/context.webp)](https://azrilmln.github.io/AzLRoute/watch.html)

Cari pengaturan kompresi atau cache melalui navigasi cepat di dashboard. Uji pada tugas kecil dan bandingkan hasil dengan permintaan awal sebelum menggunakannya pada proyek penting.

### Android dan iPhone

Jalankan gateway di komputer, aktifkan kata sandi dashboard, dan gunakan alamat HTTPS privat yang Anda kelola. Buka alamat tersebut di Safari atau Chrome, lalu pilih **Tambahkan ke Layar Utama**. Alamat 127.0.0.1 di ponsel mengarah ke ponsel itu sendiri. Ini akses web ke komputer yang aktif.

## Kelola akun

| Perintah | Fungsi |
| --- | --- |
| `azlway login` / `azlway logout` | Masuk atau cabut sesi ini. |
| `azlway plan` | Lihat paket dan batas perangkat. |
| `azlway trial` | Ajukan uji coba tujuh hari. Akun GitHub minimal 30 hari, satu kali per akun dan kunci perangkat. |
| `azlway waitlist` | Daftar untuk akses Insider. |
| `azlway redeem KODE` | Tukarkan kode undangan atau promo privat. Jaga kerahasiaan riwayat terminal. |
| `azlway license activate FILE` | Aktifkan berkas lisensi yang Anda miliki. |
| `azlway export` | Tampilkan data akun dan ID perangkat. Jangan bagikan hasilnya. |
| `azlway revoke-device ID` | Cabut perangkat lain menggunakan ID lengkap dari hasil ekspor. |

Pembayaran dan pengiriman notifikasi eksternal belum diaktifkan. Versi ini memeriksa akses saat mulai dan selama gateway berjalan. Jika izin daring tidak dapat diperbarui, gateway berhenti ketika izin habis.

<details>
<summary>Data akun dan diagnostik sukarela</summary>

Layanan akses menyimpan identitas dan usia akun GitHub, sidik jari kunci perangkat, sesi, waktu verifikasi, versi aplikasi, platform, paket dan riwayat pengelolaan akses. Pemilik dapat meninjau serta mencabut sesi dan akses perangkat. Pemeriksaan izin tidak mengirim kode proyek, prompt atau API key provider. Saat Anda menjalankan model, permintaan diteruskan ke provider sesuai rute yang dipilih.

Untuk mengizinkan laporan manual versi privacy-1, jalankan `azlway consent`. Perintah `azlway report crash` mengirim satu peristiwa beserta platform dan versi untuk statistik agregat. Tidak ada unggahan stack trace otomatis.
</details>

## Pembaruan dan bantuan

Windows memeriksa pembaruan bertanda tangan saat mulai dan setiap enam jam. Linux dan macOS memeriksa kanal engine saat dibuka. Jalankan ulang installer untuk mengganti launcher Unix. Buka ulang aplikasi untuk memakai pembaruan yang sudah disiapkan.

- **Login gagal** — pastikan jam komputer akurat dan ulangi `azlway login` di komputer yang sama.
- **Dashboard tidak terbuka** — periksa terminal dan pastikan hanya satu gateway memakai port 20130.
- **401 atau 429** — periksa kunci lokal, koneksi provider, dan sisa kuota. Uji model cadangan satu per satu.
- **Batas perangkat** — ekspor daftar perangkat lalu cabut kunci lama. Jangan menghapus data perangkat sebelum memastikan akses Anda.

[Unduhan dan checksum](https://github.com/azrilmln/AzLRoute/releases/latest) · [Hasil pemeriksaan engine](https://github.com/azrilmln/AzLRoute/actions/workflows/stable-channel.yml) · [Laporkan masalah tanpa data rahasia](https://github.com/azrilmln/AzLRoute/issues)
