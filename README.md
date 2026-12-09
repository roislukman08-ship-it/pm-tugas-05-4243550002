# Tugas Rutin 5 Pemrograman Mobile: Halaman Menu UMKM Kuliner Medan

Tugas Rutin 5 – Pemrograman Mobile (3KOM40215)

Pertemuan 5: Pengantar Flutter dan Widget Basics dengan Material Design 3

## Identitas

- Nama: Muhammad Rois Lukman Damanik
- NIM: 4243550002
- Kelas: PSIK 24 C
- Program Studi Ilmu Komputer, FMIPA, Universitas Negeri Medan

## Deskripsi Singkat

Aplikasi satu halaman untuk Kedai Gomak Medan (usaha fiktif). Halaman memuat foto dan identitas usaha, informasi kontak, serta daftar lima menu khas Medan. Pengunjung dapat menandai menu favorit dengan tombol hati, dan aplikasi mendukung mode terang dan gelap mengikuti pengaturan perangkat.

## Fitur

- **Kepala usaha.** Menampilkan foto header, nama usaha, dan deskripsi singkat. Jika file foto tidak ditemukan, aplikasi menampilkan ikon pengganti sehingga halaman tetap tampil.
- **Tombol aksi.** Tiga tombol dengan tingkat penekanan berbeda: Pesan Sekarang (`FilledButton`), Lihat Lokasi (`OutlinedButton`), dan Bagikan (`TextButton`). Ketiganya menampilkan `SnackBar` sebagai simulasi, belum terhubung ke layanan pemesanan, peta, atau berbagi.
- **Informasi kontak.** Satu `Card` berisi empat baris `ListTile`: nomor telepon, email, alamat, dan jam buka.
- **Daftar menu.** Lima menu khas Medan (Mie Gomak, Soto Medan, Lontong Medan, Bika Ambon, Es Teh Susu). Setiap menu ditampilkan oleh widget `KartuMenu` yang memuat nama, harga berformat rupiah (misalnya Rp22.000), dan kategori dalam bentuk `Chip`.
- **Menu favorit.** Tombol hati pada setiap menu dapat ditekan untuk menandai atau membatalkan favorit. Ikon berganti antara hati kosong dan hati terisi, dan `SnackBar` memberi tahu menu mana yang berubah.
- **Tema Material 3.** Seluruh warna diturunkan dari satu seed color lewat `ColorScheme.fromSeed`. Mode terang dan gelap mengikuti pengaturan tema perangkat.
- **Halaman dapat digulir.** Isi halaman memakai `ListView`, sehingga tetap nyaman dibaca pada layar kecil.
- **Pengujian otomatis.** Satu widget test memastikan ikon favorit berubah dan `SnackBar` muncul setelah tombol hati ditekan.

Batasan: status favorit hanya tersimpan selama aplikasi berjalan dan kembali kosong saat aplikasi dijalankan ulang, karena data belum disimpan ke penyimpanan lokal.

## Tangkapan Layar

| Mode Terang | Mode Gelap |
|---|---|
| ![Mode terang](screenshot/terang.png) | ![Mode gelap](screenshot/gelap.png) |

## Diagram Widget Tree

(S) = StatelessWidget, (F) = StatefulWidget

```
MenuUmkmApp (S)
└─ MaterialApp                    [theme + darkTheme, ColorScheme.fromSeed]
   └─ HalamanMenu (S)
      └─ Scaffold
         ├─ AppBar                [Text judul]
         └─ ListView
            ├─ ClipRRect > Image.asset        [foto header]
            ├─ Text nama usaha, Text deskripsi
            ├─ Wrap               [FilledButton.icon, OutlinedButton.icon, TextButton.icon]
            ├─ Card > Column      [4x ListTile dipisah Divider]
            ├─ Text "Daftar Menu"
            └─ KartuMenu x5 (S)
               └─ Card > ListTile
                  ├─ title: Text nama
                  ├─ subtitle: Wrap > Text harga, Chip kategori
                  └─ trailing: TombolFavorit (F)   <- satu-satunya Stateful
                     └─ IconButton > Icon favorite / favorite_border
```

## Penjelasan Arsitektur dan Pemilihan Stateless/Stateful

Widget tree adalah susunan widget yang saya tulis di method `build()`, mulai dari `MaterialApp`, `Scaffold`, `ListView`, sampai `KartuMenu`. Widget hanya berisi konfigurasi tampilan dan bersifat immutable, sehingga dibuat ulang setiap kali `build()` dipanggil. Element tree menghubungkan tiap widget dengan posisinya di pohon. Element bertahan lebih lama, menyimpan objek `State`, dan berperan sebagai `BuildContext`. Saat `setState()` dipanggil, Flutter membandingkan widget baru dengan yang lama berdasarkan tipe dan key. Jika sama, element dan render object lama dipakai ulang. Render tree berisi `RenderObject`, seperti `RenderFlex` dan `RenderParagraph`, yang menghitung ukuran dan posisi (layout) lalu menggambarnya ke layar (paint).

`MenuUmkmApp`, `HalamanMenu`, dan `KartuMenu` saya buat Stateless karena tampilannya hanya bergantung pada parameter atau data tetap, dan tidak ada nilai yang berubah akibat interaksi pengguna. Daftar menu, kontak, dan tema tidak berubah selama aplikasi berjalan. `TombolFavorit` saya buat Stateful karena menyimpan status `_favorit` yang berubah saat ikon hati ditekan. State itu sengaja dibatasi pada widget kecil ini, sehingga saat `setState()` dipanggil hanya tombol tersebut yang dibangun ulang, bukan seluruh halaman. Dengan begitu perubahan tetap ringan dan kode lebih mudah dipahami.

## Spesifikasi yang Dipenuhi

| Spesifikasi wajib | Penerapan |
|---|---|
| `MaterialApp` dengan `ColorScheme.fromSeed` dan `darkTheme`, tanpa warna langsung selain seed color | `lib/main.dart`; warna lain diambil dari `Theme.of(context)` |
| Kepala berisi gambar, nama usaha, deskripsi; kontak memakai `Card` + `ListTile` minimal 3 baris | `HalamanMenu`; kontak 4 baris |
| Minimal 4 menu lewat widget `KartuMenu` Stateless (nama, harga, kategori `Chip`) | `lib/kartu_menu.dart`; 5 menu di `lib/menu.dart` |
| Tombol favorit (ikon hati) Stateful kecil, ikon berubah, `SnackBar` tampil | `lib/tombol_favorit.dart` |
| Minimal 4 komponen Material 3 berbeda | `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton`, `Chip`, `Card`, `ListTile`, `SnackBar` |
| Satu widget test untuk perubahan ikon favorit | `test/widget_test.dart` |
| `flutter analyze` tanpa error, `flutter test` lulus | Sudah dijalankan, keduanya bersih |

## Struktur Proyek

```
lib/main.dart             tema, MaterialApp, HalamanMenu
lib/menu.dart             model Menu dan daftar menu
lib/kartu_menu.dart       KartuMenu (Stateless)
lib/tombol_favorit.dart   TombolFavorit (Stateful)
test/widget_test.dart     widget test tombol favorit
assets/images/            foto header
screenshot/               tangkapan layar terang dan gelap
```

Sumber foto header: <sumber foto>

## Pernyataan Penggunaan AI

Dalam mengerjakan tugas ini saya dibantu Claude untuk merancang struktur widget, menulis kode awal, dan menyusun draf README. Setelah itu aplikasi saya jalankan sendiri di browser dengan tampilan perangkat seluler, saya uji pada mode terang dan gelap, dan saya periksa dengan `flutter analyze` serta `flutter test` sampai tidak ada masalah. Saya juga mempelajari kodenya supaya bisa menjelaskannya sendiri.

## Cara Menjalankan

```
flutter pub get
flutter run
flutter analyze
flutter test
```