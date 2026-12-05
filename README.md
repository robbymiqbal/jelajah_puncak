# Jelajah Puncak

Aplikasi Flutter untuk mengenal **jalur pendakian gunung di Indonesia**: ringkasan gunung, tingkat kesulitan, rute, tips, dan lokasi puncak di peta. Seluruh kode berada dalam satu file, `lib/main.dart`.

| | |
|---|---|
| **Nama** | Robby Mochammad Iqbal |
| **NIM** | 24552011270 |
| **Kelas** | TIF RM 24 A |

---

## Fitur

| Syarat tugas | Implementasi |
|---|---|
| Splash Screen | Ilustrasi gunung dengan teks yang muncul perlahan, lalu masuk ke aplikasi |
| Halaman Dashboard | Ringkasan statistik, puncak tertinggi, pilihan level, rekomendasi pemula, dan tips |
| Maps | Peta interaktif dengan library **flutter_map** (OpenStreetMap) |
| List Informasi (CardView) | Daftar gunung dalam `Card` dengan filter level |
| Detail Informasi | Statistik, deskripsi, garis waktu jalur, dan tips keselamatan |
| Bottom Navigation | 4 menu: Beranda, Jalur, Peta, Tentang |
| About Aplikasi | Informasi aplikasi dan copyright pembuat |

---

## Tampilan Aplikasi

### 1. Dashboard (Beranda) 

![Dashboard](screenshots/01-dashboard.png)

Halaman pertama setelah splash. Bagian atas berisi sapaan **"Halo, Pendaki"** di atas ilustrasi pegunungan. Di bawahnya ada tiga kartu statistik: jumlah gunung (9), ketinggian tertinggi (3805 mdpl), dan jumlah pulau (3). Kartu **Puncak Tertinggi** menampilkan Gunung Kerinci (3.805 mdpl, Jambi) dan dapat diketuk untuk membuka detailnya. Bagian **Pilih sesuai level** membagi gunung menjadi Mudah (1), Sedang (3), dan Sulit (5). Mengetuk salah satunya membuka tab Jalur dengan filter yang sudah terpilih.

### 2. Splash Screen

![Splash](screenshots/02-splash.png)

Tampilan pembuka berupa ilustrasi pegunungan dengan matahari, judul **Jelajah Puncak**, dan tagline *"Temukan jalur, taklukkan puncak."* Teks muncul dengan efek fade-in selama sekitar 3 detik, lalu aplikasi berpindah ke halaman utama. Ilustrasinya digambar dengan kode (`CustomPainter`), sehingga tidak membutuhkan file gambar dan tidak bergantung pada internet.

### 3. Dashboard (bagian bawah)

![Dashboard bagian bawah](screenshots/03-dashboard-bawah.png)

Lanjutan dashboard setelah digulir. Bagian **Cocok untuk memulai** adalah daftar kartu yang dapat digeser ke samping, berisi gunung dengan level Mudah dan Sedang (misalnya Merbabu dan Lawu). Di bagian bawah ada kartu **Sebelum mendaki** yang merangkum persiapan dasar: cek cuaca dan status jalur, urus izin dan kuota, bawa perlengkapan, serta tidak meninggalkan sampah.

### 4. Daftar Jalur Pendakian (CardView)

![Daftar jalur](screenshots/04-daftar-jalur.png)

Menu **Jalur** menampilkan semua gunung dalam bentuk `Card`. Setiap kartu memuat ilustrasi, ketinggian, label level berwarna, nama gunung, provinsi, julukan, durasi pendakian, dan basecamp. Chip di atas (**Semua, Mudah, Sedang, Sulit**) menyaring daftar. Mengetuk kartu membuka halaman detail.

### 5. Detail Gunung (bagian atas)

![Detail atas](screenshots/05-detail-atas.png)

Halaman detail dibuka dengan header besar yang akan mengecil saat digulir. Isinya julukan gunung (contoh: *Atap Pulau Jawa*), label level, ketinggian, dan provinsi. Empat kartu info merangkum **Ketinggian, Durasi, Basecamp,** dan **Level**, diikuti deskripsi singkat tentang gunung tersebut.

### 6. Detail Gunung (jalur dan tips)

![Detail jalur](screenshots/06-detail-jalur.png)

Setelah digulir, header menyusut menjadi app bar. Bagian **Jalur pendakian** menampilkan rute sebagai garis waktu dari basecamp sampai puncak; titik terakhir berwarna oranye sebagai penanda puncak. Di bawahnya ada kotak tips khusus gunung tersebut dan tombol **Lihat di peta** yang membawa pengguna ke tab Peta dengan kamera diarahkan ke puncak.

### 7. Peta Puncak (flutter_map)

![Peta](screenshots/07-peta.png)

Peta interaktif memakai **flutter_map** dengan tile **OpenStreetMap**. Setiap gunung ditandai pin bulat yang warnanya mengikuti level kesulitan (hijau, kuning, merah). Mengetuk pin menampilkan kartu informasi di bawah, lengkap dengan tombol **Detail**. Pada tangkapan layar ini, Gunung Semeru dipilih dari tombol "Lihat di peta" sehingga kamera langsung berpindah ke lokasinya.

### 8. Tentang Aplikasi

![Tentang](screenshots/08-tentang.png)

Halaman About berisi deskripsi aplikasi, daftar fitur, teknologi yang digunakan (Flutter, flutter_map, latlong2), atribusi peta OpenStreetMap, dan catatan bahwa data bersifat perkiraan. Bagian bawah memuat kartu **Copyright** pembuat aplikasi.

---

## Teknologi

- **Flutter** dan **Dart**
- [`flutter_map`](https://pub.dev/packages/flutter_map): peta interaktif
- [`latlong2`](https://pub.dev/packages/latlong2): koordinat `LatLng`
- Peta: © OpenStreetMap contributors

Tidak ada backend atau API. Data gunung ditulis langsung di kode (`final mountains = [...]`).

## Struktur

Seluruh aplikasi ada di `lib/main.dart`:

| Bagian | Fungsi |
|---|---|
| `Mountain` dan `mountains` | Model dan data gunung |
| `SplashPage` | Halaman pembuka |
| `MainShell` | Bottom Navigation (`NavigationBar` + `IndexedStack`) |
| `DashboardPage` | Beranda |
| `ListPage`, `MountainCard` | Daftar jalur berbentuk kartu |
| `DetailPage` | Detail gunung |
| `MapPage` | Peta |
| `AboutPage` | Tentang aplikasi dan copyright |
| `_MtnPainter`, `MountainArt` | Ilustrasi gunung dengan `CustomPainter` |

## Cara Menjalankan

```bash
flutter create jelajah_puncak
cd jelajah_puncak
flutter pub add flutter_map latlong2
# ganti isi lib/main.dart dengan kode aplikasi ini
flutter run
```

Untuk Android, tambahkan izin internet di `android/app/src/main/AndroidManifest.xml`, **di atas** tag `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Catatan: pada import `latlong2`, gunakan `hide Path` agar tidak bentrok dengan `Path` milik Flutter yang dipakai untuk menggambar gunung:

```dart
import 'package:latlong2/latlong.dart' hide Path;
```

## Catatan Data

Ketinggian, tingkat kesulitan, durasi, nama jalur, dan basecamp bersifat **perkiraan umum**. Koordinat adalah titik puncak perkiraan. Sebelum mendaki, selalu periksa aturan, kuota, dan status resmi dari pengelola kawasan.

---

## Copyright

**Copyright © 2026 Robby Mochammad Iqbal**
NIM 24552011270 · Kelas TIF RM 24 A
