# Aplikasi BiteCraftKitchen (Pemesanan Makanan Restoran)

## DESKRIPSI

BiteCraftKitchen merupakan aplikasi pemesanan makanan menggunakan Flutter dan Firebase. Aplikasi ini digunakan langsung di dalam restoran untuk membantu pelanggan melakukan pemesanan makanan secara mandiri tanpa harus mengantri di kasir.

Aplikasi ini menyediakan beberapa menu makanan seperti burger, pizza, dan minuman. Pelanggan dapat melihat menu, memilih pesanan, memasukkan ke keranjang, dan melakukan pemesanan serta menyediakan fitur laporan penjualan yang hanya dapat diakses oleh admin restoran untuk memantau hasil penjualan.

## FITUR UTAMA

• Registrasi dan Login Pengguna sebagai Pelanggan atau Admin
• Tampilan Menu Makanan (Pencarian, Promosi, Menu Makanan)
• Pencarian Menu  
• Keranjang Pesanan (Menambah item makanan)  
• Struk Pemesanan 
• Riwayat Transaksi Pengguna 
• Laporan Penjualan untuk Admin
• Profil Pengguna

## DESAIN UI (FIGMA)

Desain antarmuka aplikasi BiteCraftKitchen dibuat menggunakan Figma sebagai acuan perancangan UI/UX sebelum proses implementasi aplikasi menggunakan Flutter.

🔗 **Link Figma:**  
https://www.figma.com/design/9yPctFCbbjc8Ru5muR2bit/BiteCraftKithen?node-id=0-1&t=8pDPbgjt9WDg92Ir-1

## TEKNOLOGI YANG DIGUNAKAN

| Teknologi / Library      | Versi    | Kegunaan                                                                 |
|--------------------------|----------|---------------------------------------------------------------------------|
| **Flutter SDK**          | 3.38.6   | Framework utama untuk pengembangan aplikasi mobile berbasis Android       |
| **Dart**                 | 3.10.7   | Bahasa pemrograman yang digunakan dalam pengembangan aplikasi Flutter     |
| **cupertino_icons**      | ^1.0.8   | Menyediakan ikon bergaya iOS untuk kebutuhan antarmuka pengguna (UI)     |
| **firebase_core**        | ^4.3.0   | Inisialisasi dan konfigurasi layanan Firebase pada aplikasi               |
| **firebase_auth**        | ^6.1.3   | Autentikasi pengguna (registrasi, login, dan reset kata sandi)            |
| **cloud_firestore**      | ^6.1.1   | Database NoSQL untuk menyimpan data menu, pesanan, transaksi, dan laporan |
| **firebase_storage**     | ^13.0.5  | Penyimpanan gambar (menu, profil, dan aset lainnya)                       |
| **cached_network_image** | ^3.4.1   | Menampilkan gambar dari URL dengan sistem cache agar lebih efisien        |
| **intl**                 | ^0.20.2  | Format tanggal dan mata uang (Rupiah)                                     |
| **image_picker**         | ^1.2.1   | Mengambil gambar dari galeri atau kamera perangkat                        |
| **Figma**                | -        | Perancangan Desain UI/UX                       |



## STRUKTUR FOLDER
lib/
├── main.dart
├── firebase_options.dart
│
├── models/
│   ├── produk.dart
│   ├── item_keranjang.dart
│   └── order.dart
│
├── navigasi/
│   └── app_routes.dart
│
├── screens/
│   ├── autentifikasi/
│   │   ├── masuk.dart
│   │   ├── buat_akun.dart
│   │   ├── lupa_kata_sandi.dart
│   │   └── lupa_kata_sandi2.dart
│   │
│   ├── gates/
│   │   └── kontrol_akses.dart
│   │
│   ├── pelanggan/
│   │   ├── home_page.dart
│   │   ├── detail_produk.dart
│   │   ├── cari_makanan.dart
│   │   ├── belanja.dart
│   │   ├── struk.dart
│   │   └── riwayat_transaksi.dart
│   │
│   ├── admin/
│   │   ├── admin_homepage.dart
│   │   ├── laporan_penjualan.dart
│   │   └── detail_transaksi.dart
│   │
│   ├── profil/
│   ├── main_state.dart
│   └── tampilan_awal.dart
│
├── services/
│   ├── produk.dart
│   ├── keranjang.dart
│   └── order.dart
│
├── utils/
│   ├── warna.dart
│   └── format_rupiah.dart
│
├── widgets/
│   ├── homepage/
│   │   ├── kategori_menu.dart
│   │   ├── pencarian.dart
│   │   ├── produk_card.dart
│   │   └── promo.dart
│   │
│   ├── belanja/
│   │   ├── item_keranjang.dart
│   │   ├── pembayaran.dart
│   │   ├── ringkasan.dart
│   │   └── checkout.dart
│   │
│   ├── detail_produk/
│   │   ├── header.dart
│   │   ├── informasi_produk.dart
│   │   ├── tambah_item.dart
│   │   ├── tambah_keranjang.dart
│   │   └── tambah_list.dart
│   │
│   ├── admin/
│   │   ├── admin_header.dart
│   │   └── admin_menu.dart
│   │
│   └── tentang_kami/
│       ├── header.dart
│       └── deskripsi.dart


## AKSES PENGGUNA

### User
• Melihat menu  
• Melihat detail produk
• Melakukan pemesanan  
• Melihat riwayat transaksi  
• Melihat struk pemesanan  
• Edit Profil
• Keluar Akun

### Admin
• Melihat laporan penjualan  
• Melihat rekap transaksi  
• Keluar Akun
---

## 📁 STRUKTUR FOLDER

### main.dart

Untuk menjalankan aplikasi Flutter serta melakukan proses inisialisasi awal dan inisialisasi Firebase.

### firebase_options.dart

Konfigurasi Firebase yang digunakan untuk menghubungkan aplikasi Flutter dengan layanan Firebase sesuai dengan platform yang digunakan.
---

### models/

Berisi model data yang merepresentasikan struktur data pada Cloud Firestore sebagai penghubung antara data di database dengan tampilan aplikasi.

#### Produk

Model untuk menyimpan dan merepresentasikan data menu makanan.

#### Item Keranjang

Model untuk menyimpan data sementara pesanan pengguna di keranjang.

#### Order

Model untuk merepresentasikan data transaksi atau pemesanan.
---

### services/

Pngelolaan data aplikasi.

#### Produk

Pengambilan dan pemfilteran data produk dari Cloud Firestore.

#### Item Keranjang

Pengelolaan data keranjang pesanan pengguna, seperti tambah, ubah jumlah, dan hapus item.

#### Order

Proses pembuatan, perhitungan, dan penyimpanan data pesanan ke dalam sistem.
---

### screens/

Halaman aplikasi yang dikelompokkan berdasarkan peran pengguna.

#### autentifikasi/

Untuk proses autentikasi pengguna, meliputi:

* Login
* Registrasi akun
* Reset kata sandi

#### pelanggan/

Halaman yang dapat diakses oleh pelanggan, meliputi:

* Halaman menu makanan
* Detail produk
* Keranjang pesanan
* Struk pemesanan
* Riwayat transaksi

#### admin/

Halaman admin untuk:

* Melihat laporan penjualan
* Melihat detail transaksi
---
#### gates/

Pengontrol hak akses antara pengguna dan admin berdasarkan role akun yang tersimpan pada database.

---

### widgets/
* Card produk
* Kategori menu
* Item keranjang
* Header dan menu admin

---

### utils/

* Pengaturan warna aplikasi
* Format mata uang Rupiah

---

### navigasi/

Pengaturan routing dan navigasi antar halaman aplikasi.

---

## KONTAK
- **Email** : yusyfina@gmail.com
- **GitHub** : https://github.com/Yusyfina/BiteCraftKitchen

