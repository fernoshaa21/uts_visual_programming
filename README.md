# RuangKita — E-business statis

Aplikasi toko perlengkapan rumah untuk proyek UTS Pemrograman Visual, dibuat menggunakan Flutter/Dart sesuai proyek awal.

## Menjalankan

```sh
flutter pub get
flutter run -d chrome
```

Bisa juga dijalankan pada perangkat Android atau desktop yang sudah dikonfigurasi. Tidak membutuhkan API, database, akun, atau aset dari internet. Data produk berupa konstanta lokal. Keranjang dan nomor pesanan berada dalam memori dan direset saat aplikasi dimulai ulang. Foto produk diunduh dari katalog DummyJSON dan disimpan di `assets/products/`, sehingga aplikasi tetap dapat menampilkan foto secara offline. Terdapat 40 jenis produk dan 10 varian paket isi 2; foto paket memperlihatkan satu unit dan diberi keterangan. Daftar URL sumber foto tercatat dalam `assets/products/SOURCES.json`. Nama serta harga adalah data demo lokal, bukan penawaran toko asli.

## Fitur

- 50 entri produk statis, pencarian nama, filter kategori, dan pagination 10 produk per halaman (5 halaman untuk seluruh katalog).
- Keranjang dengan tambah/kurangi/hapus barang.
- Form checkout: nama, nomor telepon, alamat, metode pembayaran, dan status member.
- Perhitungan subtotal, diskon member 10%, ongkir Rp15.000, dan total.
- Validasi input, dialog keranjang kosong, dialog checkout, konfirmasi pesanan.
- Menu koleksi, tentang aplikasi, dan kosongkan keranjang.
- Tata letak responsif untuk desktop dan ponsel.

## Pemetaan komponen soal

| Komponen | Implementasi di `lib/main.dart` |
| --- | --- |
| Common controls | Text, TextField, TextFormField, CheckboxListTile, DropdownButtonFormField, ChoiceChip, Icon |
| Container controls | Container, Row, Column, GridView, SingleChildScrollView, SizedBox |
| Button and menu events | FilledButton, IconButton, TextButton, PopupMenuButton dengan callback |
| Message box | AlertDialog untuk keranjang kosong dan pesanan berhasil |
| Form | Form, GlobalKey<FormState>, validator pada data penerima |
| Custom dialog | CheckoutDialog berupa StatefulWidget dengan ringkasan dinamis |
| Variabel | query, category, cart, member, payment, orderCount |
| Konstanta | products, shippingCost, memberDiscount, ink, paper |
| Operator aritmatika | Harga × jumlah, penjumlahan subtotal, pengurangan diskon, penambahan ongkir |
| Tipe enumeration | Category dan Payment |

**Catatan kesesuaian:** soal menyebut Visual Studio. Proyek ini menggunakan Flutter, bukan Windows Forms C#/VB.NET. Jika dosen mewajibkan Windows Forms atau kontrol native Visual Studio, teknologi ini perlu disesuaikan.

## Pemeriksaan

```sh
flutter analyze
flutter test
```

## Bahan makalah dan presentasi

Dokumentasi lengkap tersedia di [docs/README.md](docs/README.md), meliputi:

- [Dokumentasi teknis project](docs/DOKUMENTASI_PROJECT.md).
- [Draf makalah Bab I–V](docs/DRAF_MAKALAH.md).
- [Bahan PPT 12 slide dan catatan presentasi](docs/BAHAN_PPT.md).
- [Hasil pemeriksaan kode dan widget test](docs/HASIL_PEMERIKSAAN.md).

Bahan berupa Markdown; lengkapi identitas, screenshot, referensi teori, dan format kampus sebelum dikumpulkan.
# uts_visual_programming
