# 📺 OBS vMix-Style Modern Broadcast Overlay & Ticker

Overlay siaran langsung (*broadcast*) modern, ringan, dan *clean* untuk **OBS Studio** yang terinspirasi dari tampilan grafis **vMix**. Proyek ini berjalan **100% tanpa memerlukan server tambahan** (tanpa Python, Node.js, maupun XAMPP) karena menggunakan integrasi **OBS Lua Script** dan **HTML5 Browser Source**.

---

## ✨ Fitur Utama

* **Modern Running Text (Ticker):** Animasi teks berjalan super mulus (*60 FPS hardware-accelerated*) dengan latar belakang *glassmorphism* dan efek pudar (*fade mask*) di kedua ujungnya.
* **Jam Digital Real-Time:** Menampilkan waktu (jam:menit:detik) serta hari dan tanggal secara otomatis di sisi kanan *ticker*.
* **Badge Lokasi (Pojok Kiri Atas):** Menampilkan informasi lokasi siaran dengan aksen warna dinamis.
* **Logo Channel + Shimmer Effect (Pojok Kanan Atas):** Mendukung gambar logo transparan (`.png`/`.svg`/`.webp`) lengkap dengan animasi kilauan cahaya putih transparan yang melintas terus-menerus di atas logo.
* **Kontrol Langsung di OBS (Tanpa Server):** Seluruh pengaturan—mulai dari status *ON AIR / OFF AIR*, warna tema, kecepatan teks, hingga *Preset Cepat* (Live Stream, Breaking News, Promo)—dapat dikontrol langsung melalui menu **Tools → Scripts** di OBS Studio.

---

## 📁 Struktur File

Pastikan seluruh file berikut berada di dalam **satu folder yang sama** (misalnya `C:\OBS-Broadcast-Overlay\`):

```text
OBS-Broadcast-Overlay/
├── ticker.html          # File tampilan utama overlay (Browser Source)
├── ticker_control.lua   # Script kontrol antarmuka di OBS Studio
├── ticker_data.js       # File jembatan data otomatis (auto-generated oleh Lua)
├── logo.png             # File logo channel Anda (opsional, mendukung PNG/SVG/WebP)
└── README.md            # Dokumentasi proyek
```

---

## 🚀 Cara Instalasi & Penggunaan

### 1. Unduh Repositori
Clone repositori ini atau unduh sebagai ZIP lalu ekstrak ke folder pilihan Anda di komputer:
```bash
git clone https://github.com/doeyekh/obs-modern-ticker.git
```

### 2. Siapkan Logo Channel (Opsional)
* Letakkan file gambar logo Anda di dalam folder proyek yang sama dengan `ticker.html`.
* Ubah nama file gambar menjadi **`logo.png`** (atau sesuaikan nama filenya nanti di panel kontrol OBS).
* *Catatan:* Jika file gambar tidak ditemukan, overlay akan otomatis menampilkan teks logo cadangan bergaya modern.

### 3. Pasang Overlay ke Scene OBS Studio
1. Buka **OBS Studio**.
2. Pada panel **Sources**, klik ikon **`+`** → pilih **Browser**.
3. Beri nama source (contoh: `Broadcast Overlay`), lalu klik **OK**.
4. Centang opsi **Local file**.
5. Klik **Browse**, lalu pilih file **`ticker.html`**.
6. Atur ukuran resolusi:
   * **Width:** `1920`
   * **Height:** `1080`
7. Klik **OK** untuk menyimpan.

### 4. Aktifkan Panel Kontrol (OBS Lua Script)
1. Pada menu bar bagian atas OBS Studio, klik **Tools** → **Scripts**.
2. Klik ikon **`+`** di pojok kiri bawah jendela *Scripts*.
3. Pilih file **`ticker_control.lua`** dari folder proyek Anda, lalu klik **Open**.
4. Panel kontrol akan langsung muncul di sisi kanan jendela *Scripts*.

---

## 🎛️ Panduan Panel Kontrol

Di dalam jendela **Tools → Scripts**, Anda dapat mengatur seluruh elemen siaran secara *real-time*:

| Pengaturan | Fungsi |
| :--- | :--- |
| **ON AIR: Tampilkan Running Text** | Menampilkan atau menyembunyikan *ticker* bawah dengan animasi *slide*. |
| **Tampilkan Jam Digital** | Mengaktifkan/menonaktifkan jam dan tanggal di pojok kanan bawah. |
| **Tampilkan Lokasi & Nama Lokasi** | Mengatur teks lokasi siaran di pojok kiri atas. |
| **Tampilkan Logo & Nama File Logo** | Mengatur visibilitas logo di pojok kanan atas dan nama file gambarnya. |
| **Hilangkan Kotak Background Logo** | Membuat area logo sepenuhnya transparan tanpa kotak *glassmorphism*. |
| **Preset 1 / 2 / 3** | Mengubah tema warna, label *badge*, dan isi berita dalam 1 klik (*Live Stream*, *Breaking News*, *Special Promo*). |
| **Label Badge Kiri** | Mengubah teks kategori di sisi kiri *ticker* (misal: `LIVE UPDATE`, `INFO`). |
| **Warna Aksen (Hex)** | Mengubah warna utama *badge*, pin lokasi, dan pemisah teks (contoh: `#2563eb`, `#dc2626`). |
| **Kecepatan Jalan** | Mengatur kecepatan gulir teks dalam satuan pixel per detik (`40` – `250`). |
| **Daftar Teks** | Isi berita yang berjalan. Tekan **Enter** (baris baru) untuk memisahkan antar poin informasi. |

---

## 💡 Tips Penggunaan saat Live

* **Docking Jendela Kontrol:** Anda dapat membiarkan jendela **Scripts** terbuka di monitor kedua atau di samping jendela utama OBS agar mudah mengganti teks berita kapan saja saat siaran berlangsung.
* **Refresh Cache:** Jika Anda melakukan pengeditan manual pada kode CSS/HTML di `ticker.html`, buka **Properties** pada Browser Source di OBS lalu klik tombol **Refresh cache of current page** di bagian paling bawah.

---

## 📄 Lisensi

Proyek ini bersifat *open-source* dan bebas digunakan maupun dimodifikasi untuk kebutuhan *live streaming* pribadi, komunitas, maupun komersial.