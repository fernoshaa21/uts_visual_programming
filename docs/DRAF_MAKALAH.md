# Perancangan dan Implementasi Aplikasi Simulasi Toko Perlengkapan Rumah RuangKita Menggunakan Flutter

> Draf isi makalah berdasarkan implementasi repository. Sesuaikan identitas, format kampus, sitasi teori, dan tambahkan screenshot sebelum dikumpulkan. Bagian bertanda kurung siku perlu diisi. Dokumen ini merupakan bahan tulisan, bukan berkas Word yang sudah ditata.

## Halaman judul

**MAKALAH UJIAN TENGAH SEMESTER — PEMROGRAMAN VISUAL**

**Perancangan dan Implementasi Aplikasi Simulasi Toko Perlengkapan Rumah RuangKita Menggunakan Flutter**

Disusun oleh: [Nama mahasiswa / anggota kelompok]  
NIM: [NIM]  
Kelas: [Kelas]  
Dosen pengampu: [Nama dosen]  
Program studi: [Program studi]  
Fakultas / perguruan tinggi: [Nama institusi]  
Tahun: [Tahun pengumpulan]

## Abstrak

RuangKita merupakan aplikasi simulasi toko perlengkapan rumah yang dikembangkan menggunakan Flutter dan Dart untuk menerapkan konsep Pemrograman Visual. Aplikasi menyediakan katalog 50 entri produk, pencarian nama, filter kategori, pagination, keranjang belanja, dan formulir checkout. Antarmuka dibangun menggunakan komponen Material 3, sedangkan perubahan data tampilan dikelola melalui StatefulWidget dan setState. Proses checkout mencakup validasi identitas penerima, pilihan metode pembayaran simulasi, diskon member sebesar 10%, serta ongkos kirim tetap sebesar Rp15.000. Data produk dan gambar disimpan secara lokal, sementara keranjang serta penghitung pesanan berada dalam memori. Repository menyediakan tiga widget test untuk memeriksa alur belanja, render awal pada ukuran ponsel, serta pencarian dan pagination. Aplikasi menunjukkan penerapan kontrol antarmuka, event, formulir, dialog, variabel, konstanta, operator, dan enumeration dalam satu kasus penggunaan. Ruang lingkupnya terbatas pada simulasi karena belum menggunakan database, autentikasi, atau pembayaran nyata.

**Kata kunci:** Flutter, Dart, pemrograman visual, katalog produk, simulasi transaksi.

## BAB I — Pendahuluan

### 1.1 Latar belakang

Antarmuka toko digital dapat digunakan sebagai studi kasus pembelajaran Pemrograman Visual karena melibatkan penyajian informasi, penerimaan input, pemrosesan data, dan umpan balik kepada pengguna. Interaksi seperti mencari produk, mengubah jumlah barang, dan mengisi formulir memerlukan keterhubungan antara kontrol visual dengan logika program.

Project RuangKita dikembangkan untuk menerapkan konsep tersebut pada simulasi toko perlengkapan rumah. Pengguna dapat menelusuri katalog, mengelola keranjang, dan menyelesaikan checkout simulasi. Data lokal digunakan agar fokus implementasi berada pada interaksi antarmuka dan aturan perhitungan tanpa ketergantungan backend saat aplikasi berjalan.

### 1.2 Rumusan masalah

1. Bagaimana membangun antarmuka katalog yang mendukung pencarian, kategori, dan pagination?
2. Bagaimana menerapkan event untuk memperbarui keranjang dan ringkasan pembayaran?
3. Bagaimana memvalidasi formulir sebelum menampilkan keberhasilan pesanan?
4. Bagaimana menerapkan materi Pemrograman Visual pada aplikasi Flutter?

### 1.3 Tujuan

Mengimplementasikan prototipe toko dengan katalog responsif, pengelolaan keranjang, validasi checkout, dan perhitungan transaksi; sekaligus menjelaskan penggunaan kontrol visual, event, variabel, konstanta, operator, serta enum.

### 1.4 Manfaat

Project menjadi sarana latihan menghubungkan komponen antarmuka dengan state aplikasi. Dokumentasi implementasi juga dapat menjadi acuan pengembangan fitur penyimpanan dan transaksi pada tahap berikutnya.

### 1.5 Batasan masalah

Katalog berisi 50 entri statis untuk kategori furnitur, dekorasi, pencahayaan, dan dapur. Pencarian hanya berdasarkan nama. Keranjang dan nomor pesanan bersifat sementara. Keanggotaan ditentukan melalui checkbox, ongkir bernilai tetap, dan metode pembayaran hanya simulasi. Aplikasi tidak menyediakan akun, stok, database, admin, maupun histori transaksi.

## BAB II — Landasan Konsep

> Penjelasan berikut menghubungkan konsep dengan kode project. Tambahkan sitasi dari sumber teori yang benar-benar dibaca sesuai gaya sitasi kampus.

### 2.1 Pemrograman visual dan event

Dalam project ini, antarmuka disusun dari komponen yang memiliki properti serta callback. Tombol tambah menjalankan onPressed, kolom pencarian menjalankan onChanged, dan menu menjalankan onSelected. Callback mengubah state yang selanjutnya ditampilkan kembali kepada pengguna.

### 2.2 Flutter, Dart, dan widget

Flutter digunakan sebagai kerangka antarmuka dan Dart sebagai bahasa pemrograman. Struktur tampilan tersusun atas widget, antara lain Text, Container, Row, Column, GridView, dan komponen form. ShopApp merupakan StatelessWidget, sedangkan ShopPage dan CheckoutDialog menggunakan StatefulWidget karena memiliki data interaksi yang dapat berubah.

### 2.3 State dan pembaruan tampilan

State menyimpan kondisi interaksi, misalnya query pencarian, kategori aktif, jumlah barang, dan status member. Pemanggilan setState memberi tahu framework bahwa tampilan perlu dibangun ulang. Pada implementasi ini, state belum disimpan secara permanen sehingga dimulai kembali ketika aplikasi diulang dari awal.

### 2.4 Model data, koleksi, dan enumeration

Class Product menyatukan informasi satu produk. List produk menjadi sumber katalog, sedangkan Map<Product, int> memasangkan produk dengan kuantitas keranjang. Enum Category dan Payment membatasi pilihan pada nilai yang didefinisikan program.

### 2.5 Formulir dan validasi

Formulir checkout memakai Form dan GlobalKey<FormState>. Validator pada TextFormField memeriksa nama, format telepon, dan panjang alamat. Validasi mencegah proses dilanjutkan ketika syarat input belum terpenuhi, tetapi tidak membuktikan identitas penerima secara nyata.

## BAB III — Analisis dan Perancangan

### 3.1 Analisis kebutuhan

Kebutuhan fungsional mencakup penayangan katalog, pencarian nama, filter kategori, navigasi halaman, perubahan kuantitas, pengosongan keranjang, pengisian checkout, perhitungan pembayaran, dan konfirmasi pesanan. Kebutuhan rancangan antarmuka mencakup penyesuaian layout berdasarkan ruang layar, pemberian pesan input tidak valid, dan penggunaan gambar lokal.

### 3.2 Struktur sistem

Aplikasi berjalan dengan sumber data lokal. ShopApp mengatur tema dan halaman awal. ShopPage mengelola katalog serta keranjang. CheckoutDialog menangani formulir dan ringkasan transaksi. ProductPhoto memuat aset gambar dengan ikon cadangan. Seluruh implementasi tersebut masih ditempatkan pada lib/main.dart.

### 3.3 Rancangan data

Product memiliki atribut name, caption, imagePath, price, category, icon, dan color. Harga disimpan sebagai integer rupiah. Keranjang menggunakan Map dengan nilai integer sebagai kuantitas. Tidak ada tabel database atau penyimpanan record pesanan.

### 3.4 Alur penggunaan

Pengguna membuka aplikasi, mencari atau memfilter produk, memilih barang, dan mengatur kuantitas. Ketika checkout ditekan, aplikasi memeriksa isi keranjang. Keranjang kosong menghasilkan pesan pemberitahuan; keranjang berisi membuka formulir. Pengguna mengisi data, memilih pembayaran, dan menentukan status member. Form valid menghasilkan dialog berhasil serta pengosongan keranjang. Pembatalan menutup formulir tanpa menghapus keranjang.

### 3.5 Rancangan perhitungan

Subtotal diperoleh dari penjumlahan harga dikali jumlah setiap produk. Diskon dihitung sebesar 10% subtotal dan dibulatkan ke rupiah ketika checkbox member aktif. Total merupakan subtotal dikurangi diskon lalu ditambah ongkir Rp15.000. Untuk satu Kursi Senja Rp850.000, total nonmember adalah Rp865.000 dan total member Rp780.000.

### 3.6 Rancangan antarmuka

Halaman memuat header, area pengenalan, pencarian, kategori, grid produk, pagination, dan panel keranjang. Pada layar lebar minimal 1.050 piksel, keranjang berada di sisi katalog. Pada layar lebih kecil, keranjang berada setelah katalog. Dialog checkout menyediakan area gulir untuk membantu akses field pada ruang terbatas.

[Sisipkan diagram alur dari DOKUMENTASI_PROJECT.md serta gambar rancangan/tampilan aktual.]

## BAB IV — Implementasi dan Pengujian

### 4.1 Implementasi katalog

Data katalog didefinisikan sebagai konstanta berisi 50 entri yang mencakup 40 jenis produk dan 10 varian paket isi dua. Filter menggabungkan kecocokan kategori dengan pencarian nama tanpa membedakan kapitalisasi. Hasil kemudian dibagi dengan ukuran halaman 10 entri menggunakan skip dan take. Kata pencarian atau kategori baru mengembalikan indeks halaman ke nol.

### 4.2 Implementasi keranjang

Penambahan produk memperbarui nilai pada Map keranjang. Jika produk belum ada, nilai awal dianggap nol lalu ditambah satu. Pengurangan pada kuantitas satu menghapus produk dari Map. Getter menghitung total unit dan subtotal berdasarkan isi keranjang saat itu.

### 4.3 Implementasi checkout

CheckoutDialog menerima salinan Map keranjang. Nama wajib berisi karakter setelah spasi tepi dibuang, telepon harus memiliki 10–15 digit dengan tanda tambah opsional di awal, dan alamat harus berisi minimal 10 karakter. Perubahan checkbox member memperbarui total secara langsung.

Tombol Buat pesanan hanya mengembalikan hasil sukses setelah validator lolos. Halaman utama membersihkan keranjang, menaikkan penghitung pesanan, dan menampilkan nomor dengan format RK-0001. Data penerima tidak disimpan, dan nomor dapat berulang setelah aplikasi dimulai ulang.

### 4.4 Penerapan komponen visual

Kontrol input mencakup TextField, TextFormField, DropdownButtonFormField, ChoiceChip, dan CheckboxListTile. Container, Row, Column, serta GridView membentuk tata letak. Interaksi tombol dan menu ditangani oleh callback. AlertDialog dipakai untuk pesan serta dialog checkout khusus. Konstanta ongkir dan diskon, variabel state, operator aritmatika, serta enum memperlihatkan penerapan konsep dasar pemrograman.

### 4.5 Pengujian

Pengujian menggunakan analisis statis dan widget test yang tersedia pada repository. Test pertama mencakup penambahan produk, pencarian, perubahan total member, validasi nama kosong, dan pesanan berhasil. Test kedua memeriksa render awal pada permukaan 390 × 844 tanpa exception yang tertangkap test. Test ketiga memeriksa jumlah produk, pagination, pencarian, dan kondisi hasil kosong.

Hasil eksekusi pemeriksaan pada sesi dokumentasi dicatat pada `HASIL_PEMERIKSAAN.md`. Hasil widget test tidak dapat digeneralisasi sebagai bukti seluruh fitur dan perangkat telah lolos uji. Pengujian manual tambahan perlu dicatat terpisah dengan langkah, hasil aktual, dan bukti gambar.

| Skenario manual tambahan | Hasil yang diharapkan | Hasil aktual |
|---|---|---|
| Checkout tanpa barang | Dialog keranjang kosong | [Isi setelah diuji] |
| Kurangi barang dari jumlah satu | Barang hilang dari keranjang | [Isi setelah diuji] |
| Pilih kategori Dapur | Hanya produk Dapur tampil | [Isi setelah diuji] |
| Masukkan telepon tidak valid | Pesan kesalahan telepon | [Isi setelah diuji] |
| Isi alamat kurang dari 10 karakter | Pesan kesalahan alamat | [Isi setelah diuji] |
| Batalkan checkout | Isi keranjang tetap | [Isi setelah diuji] |
| Kosongkan keranjang melalui menu | Seluruh barang terhapus | [Isi setelah diuji] |

### 4.6 Pembahasan dan keterbatasan

Implementasi menyediakan alur belanja lokal dengan perhitungan deterministik dan umpan balik visual. Penggunaan data konstan mempermudah demonstrasi tanpa layanan jaringan saat runtime. Namun, state sementara membuat aplikasi belum mendukung pemulihan keranjang atau histori pesanan. Pilihan pembayaran dan member belum terhubung ke layanan nyata. Selain itu, belum dilakukan studi pengguna maupun pengukuran performa terstruktur sehingga efektivitas usability tidak dapat disimpulkan dari test yang tersedia.

[Sisipkan screenshot katalog, keranjang, checkout, validasi, konfirmasi, dan tampilan ponsel beserta caption.]

## BAB V — Penutup

### 5.1 Kesimpulan

RuangKita mengimplementasikan simulasi toko perlengkapan rumah dengan katalog, pencarian, kategori, pagination, keranjang, dan checkout. Project menerapkan kontrol visual dan event serta memadukannya dengan validasi dan perhitungan transaksi. Ruang lingkup aplikasi masih berupa prototipe lokal; konfirmasi yang tampil tidak merepresentasikan pembayaran atau penyimpanan pesanan nyata.

### 5.2 Saran

Pengembangan berikutnya dapat mencakup pemisahan kode, model pesanan, penyimpanan permanen, autentikasi pengguna/member, pengelolaan stok, serta integrasi pembayaran. Pengujian perlu diperluas untuk validasi input, perubahan keranjang, dan interaksi pada berbagai ukuran perangkat.

## Sumber implementasi dan bahan daftar pustaka

Sumber yang diperiksa untuk draf ini adalah `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`, `README.md`, dan `assets/products/SOURCES.json` dalam repository project. Daftar sumber foto tersedia pada berkas SOURCES.json; nama serta harga produk merupakan data demo lokal.

Untuk landasan teori, lengkapi daftar pustaka menggunakan dokumentasi resmi Flutter, dokumentasi Dart, atau referensi perkuliahan yang benar-benar dibaca. Cantumkan judul halaman, URL, dan tanggal akses aktual sesuai format kampus. Draf ini tidak mengklaim telah menelaah sumber teori eksternal tersebut.

## Catatan penyesuaian tugas

README awal menyebut soal menggunakan istilah Visual Studio. Project yang dibahas adalah Flutter/Dart, bukan Windows Forms. Sesuaikan pernyataan teknologi dengan implementasi dan ketentuan dosen.
