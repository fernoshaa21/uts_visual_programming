# Dokumentasi Project RuangKita

Dokumen ini menjelaskan implementasi yang tersedia di repository sebagai bahan penyusunan makalah dan presentasi UTS Pemrograman Visual. Dokumentasi disusun dari `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`, dan daftar sumber aset.

## 1. Identitas dan ruang lingkup

| Aspek | Keterangan |
|---|---|
| Nama aplikasi | RuangKita |
| Jenis | Prototipe toko perlengkapan rumah / simulasi transaksi |
| Teknologi | Flutter, Dart, Material 3 |
| Versi project | 1.0.0+1 |
| Batas SDK Dart dalam konfigurasi | ^3.10.7 |
| Sumber data | Daftar produk konstan dan gambar lokal |
| Penyimpanan state | Memori aplikasi melalui StatefulWidget dan setState |
| Backend, database, API saat runtime | Belum tersedia |

Project menyediakan folder platform Android, iOS, web, Windows, macOS, dan Linux. Ketersediaan folder tidak membuktikan aplikasi telah diuji atau dirilis pada seluruh platform.

## 2. Tujuan aplikasi

Aplikasi mendemonstrasikan pemrograman antarmuka berbasis event: menampilkan katalog, menerima input pencarian, mengelola keranjang, memvalidasi formulir, menghitung pembayaran, dan menampilkan dialog hasil. Transaksi digunakan untuk pembelajaran dan tidak memproses pembayaran maupun pengiriman nyata.

## 3. Fitur yang tersedia

1. Katalog 50 entri: 40 jenis produk dan 10 varian paket isi dua. Gambar paket tetap menampilkan satu unit dengan keterangan paket pada produk.
2. Kategori Furnitur, Dekorasi, Pencahayaan, dan Dapur; pilihan Semua menampilkan seluruh kategori.
3. Pencarian berdasarkan nama tanpa membedakan huruf besar dan kecil. Pencarian dan kategori diterapkan bersamaan.
4. Pagination maksimal 10 produk per halaman; katalog lengkap memiliki lima halaman. Pergantian kata pencarian atau kategori mengembalikan halaman ke awal.
5. Keranjang dengan penambahan, pengurangan, dan penghapusan produk ketika jumlah dikurangi dari satu menjadi nol.
6. Menu Semua koleksi, Tentang aplikasi, dan Kosongkan keranjang. Semua koleksi mereset filter dan pencarian.
7. Checkout dengan nama, telepon, alamat, pilihan pembayaran, dan checkbox member.
8. Subtotal otomatis, diskon member 10%, ongkir tetap Rp15.000, dan total pembayaran.
9. Pesan keranjang kosong, notifikasi penambahan barang, dan dialog pesanan berhasil.
10. Tata letak responsif serta ikon pengganti jika gambar gagal dimuat.

## 4. Struktur repository

```text
lib/main.dart                 Model, data produk, antarmuka, dan logika transaksi
assets/products/*.webp        Foto produk lokal
assets/products/SOURCES.json  Catatan sumber foto
test/widget_test.dart         Tiga widget test
pubspec.yaml                  Konfigurasi SDK, dependensi, dan aset
analysis_options.yaml         Konfigurasi analisis kode
android/ ios/ web/             Konfigurasi target aplikasi
windows/ macos/ linux/         Konfigurasi target desktop
docs/                         Dokumentasi, draf makalah, dan bahan presentasi
```

Seluruh kode aplikasi masih berada dalam satu file. Pemisahan model, halaman, widget, dan layanan dapat dilakukan ketika cakupan bertambah.

## 5. Komponen dan tanggung jawab

| Komponen | Tanggung jawab |
|---|---|
| `main()` | Menjalankan `ShopApp` |
| `Product` | Model immutable: nama, caption, harga, kategori, ikon, warna, dan path gambar |
| `Category` | Enum kategori termasuk pilihan Semua |
| `Payment` | Enum transfer dan COD |
| `products` | Data katalog konstan |
| `rupiah()` | Pembulatan dan format nominal dengan pemisah ribuan titik |
| `label()` | Mengubah enum kategori menjadi teks tampilan |
| `ShopApp` | MaterialApp, tema Material 3, dan halaman awal |
| `ShopPage` / `_ShopPageState` | Pencarian, kategori, pagination, keranjang, dan penghitung pesanan |
| `CheckoutDialog` / `_CheckoutDialogState` | Form, validasi, pilihan pembayaran/member, dan perhitungan total |
| `ProductPhoto` | Memuat gambar aset dan menampilkan ikon ketika gagal |

Hubungan komponen:

```mermaid
flowchart TD
  A[main] --> B[ShopApp]
  B --> C[ShopPage]
  D[products: List Product] --> C
  E[Gambar aset lokal] --> F[ProductPhoto]
  C --> F
  C --> G[Keranjang: Map Product, int]
  G --> H[CheckoutDialog]
  H --> I{Form valid dan dikirim?}
  I -->|Ya| J[Kosongkan keranjang dan tambah nomor pesanan]
  J --> K[Dialog berhasil]
  I -->|Batal atau belum valid| C
```

Tidak terdapat arsitektur client-server atau skema tabel database dalam implementasi saat ini.

## 6. State dan alur data

| State | Tipe | Fungsi |
|---|---|---|
| `query` | String | Kata pencarian |
| `category` | Category | Filter aktif |
| `currentPage` | int | Indeks halaman mulai dari nol |
| `pageSize` | konstanta int | Batas 10 entri per halaman |
| `cart` | Map<Product, int> | Produk dan kuantitas |
| `orderCount` | int | Penghitung pesanan selama sesi |
| `member` | bool | Mengaktifkan diskon tanpa autentikasi member |
| `payment` | Payment | Pilihan metode pembayaran simulasi |
| `form` | GlobalKey<FormState> | Menjalankan validasi field |

`setState()` memicu pembaruan tampilan ketika state berubah. Getter `count` menjumlahkan seluruh unit barang, bukan jumlah jenis produk. Getter `subtotal` menjumlahkan harga dikali kuantitas. `TextEditingController` dibersihkan melalui `dispose()`.

Checkout menerima salinan keranjang melalui `Map.of(cart)`. Dialog mengembalikan `true` jika form valid dan tombol Buat pesanan ditekan. Halaman kemudian membersihkan keranjang, menaikkan penghitung, dan menampilkan nomor `RK-0001`, `RK-0002`, dan seterusnya. Nomor ini tidak unik lintas sesi. Input penerima tidak disimpan ke model pesanan, database, atau berkas; pilihan pembayaran tidak digunakan untuk memproses transaksi.

## 7. Algoritma dan aturan bisnis

```text
filtered = produk yang sesuai kategori DAN nama mengandung query
pageCount = ceil(jumlah filtered / 10)
pageItems = filtered.skip(currentPage * 10).take(10)
subtotal = jumlah(harga produk × kuantitas)
diskon = member ? round(subtotal × 0,10) : 0
total = subtotal − diskon + 15.000
```

Contoh satu Kursi Senja seharga Rp850.000:

| Komponen | Nonmember | Member |
|---|---:|---:|
| Subtotal | Rp850.000 | Rp850.000 |
| Diskon | Rp0 | Rp85.000 |
| Ongkir | Rp15.000 | Rp15.000 |
| Total | Rp865.000 | Rp780.000 |

Diskon dihitung dari subtotal barang dan tidak mengurangi ongkir. Status member dipilih pengguna melalui checkbox dan belum diverifikasi oleh sistem.

## 8. Validasi input

| Input/kondisi | Aturan dan perilaku |
|---|---|
| Nama | Tidak boleh kosong setelah `trim()` |
| Telepon | Regex `^\+?[0-9]{10,15}$`: 10–15 digit dengan tanda + opsional di awal |
| Alamat | Minimal 10 karakter setelah `trim()` |
| Keranjang kosong | Checkout menampilkan dialog dan tidak membuka form |
| Form tidak valid | Pesan kesalahan ditampilkan, pesanan tidak dibuat |
| Tombol Batal | Dialog ditutup, keranjang tetap ada |

Nomor telepon dengan spasi atau tanda hubung di tengah tidak lolos validasi. Validasi ini memeriksa format, bukan kepemilikan nomor atau kebenaran alamat.

## 9. Penerapan materi Pemrograman Visual

| Materi | Penerapan |
|---|---|
| Common controls | Text, TextField, TextFormField, Icon, ChoiceChip, CheckboxListTile, DropdownButtonFormField |
| Container controls | Container, Row, Column, GridView, SizedBox, SingleChildScrollView |
| Event tombol/menu | onPressed, onChanged, onSelected pada tombol, input, dan PopupMenuButton |
| Message box | AlertDialog keranjang kosong dan keberhasilan |
| Form | Form, GlobalKey<FormState>, validator |
| Dialog khusus | CheckoutDialog sebagai StatefulWidget |
| Variabel dan konstanta | query, cart, member; products, shippingCost, memberDiscount |
| Operator | Perkalian, penjumlahan, pengurangan, perbandingan, logika AND/OR, ternary |
| Enumeration | Category dan Payment |
| Percabangan/perulangan | if, switch expression, map, fold, List.generate |

README awal mencatat bahwa soal menyebut Visual Studio. Implementasi ini menggunakan Flutter/Dart. Kesesuaian dengan kewajiban Windows Forms C#/VB.NET perlu mengikuti ketentuan dosen; dokumentasi ini tidak menyatakan aplikasi dibuat dengan Windows Forms.

## 10. Desain responsif

Pada lebar layar minimal 1.050 piksel, keranjang berada di samping katalog dengan lebar 350 piksel. Di bawah batas itu, keranjang tampil setelah katalog. Grid mengikuti lebar area katalog: lebih dari 730 piksel menjadi tiga kolom, lebih dari 420 menjadi dua, dan sisanya satu kolom. Karena batas grid memakai lebar area katalog, nilainya berbeda dari lebar layar keseluruhan.

Tema memakai hijau gelap `#203D35`, latar `#F6F5F0`, kartu putih, dan sudut membulat. `SingleChildScrollView` memungkinkan halaman serta isi checkout digulir.

## 11. Menjalankan dan memeriksa

Prasyarat: Flutter SDK yang kompatibel dengan batas Dart di pubspec, perangkat/browser target, dan dependensi yang telah diunduh.

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

Untuk Android atau desktop, gunakan perangkat yang sudah dikonfigurasi pada `flutter devices`. Internet dapat dibutuhkan untuk pemasangan SDK/dependensi awal. Setelah terpasang dan aplikasi berjalan, katalog serta gambar tidak memanggil API jaringan.

Tiga widget test yang tersedia memeriksa:

1. Pencarian, penambahan ke keranjang, checkout, diskon, validasi nama kosong, dan konfirmasi `RK-0001` pada permukaan 1440 × 1100.
2. Render awal pada ukuran ponsel 390 × 844 tanpa exception yang tertangkap test.
3. Jumlah 50 produk dengan nama unik, 10 produk per halaman, navigasi halaman, reset halaman saat pencarian, dan hasil pencarian kosong.

Tes tersebut tidak membuktikan seluruh alur pada semua perangkat. Skenario manual tambahan: filter kategori, pengurangan kuantitas hingga terhapus, menu kosongkan keranjang, checkout kosong, pembatalan, telepon salah format, alamat terlalu pendek, dan pemilihan COD. Jangan mencantumkan skenario manual sebagai lulus sebelum benar-benar dijalankan.

## 12. Keterbatasan dan pengembangan

- Keranjang dan nomor pesanan hilang saat aplikasi dimulai ulang.
- Belum ada akun, autentikasi member, stok, admin, histori pesanan, atau pelacakan.
- Pembayaran transfer/COD sebatas pilihan simulasi.
- Ongkir tetap dan tidak memakai lokasi penerima.
- Nama/harga merupakan data demo; foto bersumber dari katalog DummyJSON dan disimpan lokal. Rincian sumber ada di `assets/products/SOURCES.json`.
- Belum ada pengukuran usability, performa terstruktur, atau pengujian semua platform.

Usulan pengembangan: pisahkan kode per tanggung jawab; tambahkan model pesanan dan penyimpanan; integrasikan backend serta stok; implementasikan autentikasi dan pembayaran; perluas pengujian. Usulan tersebut belum menjadi fitur saat ini.

## 13. Bukti visual untuk laporan

Ambil tangkapan layar katalog desktop, hasil pencarian/filter, halaman kedua, keranjang, checkout nonmember/member, validasi input, dialog berhasil, dan tampilan ponsel. Gunakan caption yang menjelaskan perilaku pada tiap gambar. Dokumentasi ini belum menyertakan screenshot aplikasi.
