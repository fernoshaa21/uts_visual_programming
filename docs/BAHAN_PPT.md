# Bahan PPT dan Catatan Presentasi RuangKita

Bahan untuk 12 slide dengan target durasi sekitar 8–10 menit termasuk demo singkat. Ini adalah naskah slide yang dapat dipindahkan ke PowerPoint, bukan berkas .pptx. Ganti identitas dan tambahkan screenshot aktual.

## Slide 1 — Judul

**RuangKita**  
Aplikasi Simulasi Toko Perlengkapan Rumah  
UTS Pemrograman Visual — Flutter & Dart  
[Nama / NIM / Kelas / Dosen]

**Visual:** screenshot katalog sebagai gambar utama.

**Catatan pembicara:** “RuangKita adalah project simulasi belanja perlengkapan rumah. Fokusnya adalah penerapan kontrol visual, event, pengelolaan state, validasi, dan perhitungan transaksi.”

## Slide 2 — Latar Belakang dan Tujuan

- Studi kasus toko menggabungkan input, tampilan data, dan perhitungan.
- Tujuan: membuat alur katalog → keranjang → checkout simulasi.
- Materi utama: kontrol, event, form, dialog, dan logika program.

**Catatan pembicara:** Jelaskan bahwa project ditujukan untuk demonstrasi pembelajaran. Pembayaran serta pengiriman tidak diproses secara nyata.

## Slide 3 — Teknologi dan Ruang Lingkup

- Flutter dan Dart dengan komponen Material 3.
- Produk serta gambar berasal dari data lokal.
- State memakai StatefulWidget dan setState.
- Belum memakai backend, database, atau autentikasi.

**Visual:** tiga kotak: Data lokal → UI Flutter → Interaksi pengguna.

**Catatan pembicara:** Bedakan data konstan produk dengan state keranjang yang berubah selama sesi. Folder platform tersedia, tetapi pengujian semua platform belum dibuktikan.

## Slide 4 — Fitur Utama

- 50 entri katalog: 40 jenis produk dan 10 varian paket.
- Pencarian nama dan empat kategori produk.
- Pagination 10 produk per halaman.
- Keranjang, checkout, diskon member, dan dialog konfirmasi.

**Visual:** screenshot katalog dengan penanda pencarian, kategori, dan pagination.

**Catatan pembicara:** Pilihan Semua adalah filter tambahan, bukan kategori produk kelima. Foto varian paket menampilkan satu unit dengan keterangan paket.

## Slide 5 — Struktur Program

- Product: model informasi produk.
- ShopApp: tema dan halaman awal.
- ShopPage: katalog, filter, halaman, dan keranjang.
- CheckoutDialog: input, validasi, dan total.
- ProductPhoto: gambar lokal dan ikon cadangan.

**Visual:** diagram hubungan komponen dari dokumentasi teknis.

**Catatan pembicara:** Seluruh kode aplikasi saat ini berada di lib/main.dart. Pemisahan file merupakan rencana pengembangan ketika program membesar.

## Slide 6 — Alur Pengguna

Buka katalog → cari/filter → tambah barang → atur jumlah → checkout → isi form → validasi → konfirmasi.

- Keranjang kosong menghasilkan pesan.
- Form tidak valid menampilkan kesalahan.
- Pesanan berhasil mengosongkan keranjang.

**Visual:** diagram alur dengan percabangan “form valid?”.

**Catatan pembicara:** Pembatalan menutup checkout tanpa menghapus keranjang. Nomor pesanan hanya penghitung dalam sesi.

## Slide 7 — Komponen Pemrograman Visual

| Materi | Contoh |
|---|---|
| Input | TextField, TextFormField, checkbox, dropdown |
| Layout | Container, Row, Column, GridView |
| Event | onPressed, onChanged, onSelected |
| Form/dialog | Form, validator, AlertDialog |
| Dasar pemrograman | Variabel, konstanta, operator, enum |

**Catatan pembicara:** Contohkan event tombol tambah yang mengubah Map keranjang lalu memanggil setState agar jumlah serta subtotal diperbarui.

## Slide 8 — Perhitungan Transaksi

Subtotal = Σ(harga × jumlah)  
Diskon member = 10% × subtotal, dibulatkan ke rupiah  
Total = subtotal − diskon + Rp15.000

| Contoh: 1 Kursi Senja | Nonmember | Member |
|---|---:|---:|
| Subtotal | Rp850.000 | Rp850.000 |
| Diskon | Rp0 | Rp85.000 |
| Total termasuk ongkir | Rp865.000 | Rp780.000 |

**Visual:** screenshot ringkasan checkout dengan checkbox member aktif.

**Catatan pembicara:** Diskon hanya berlaku untuk subtotal barang. Status member dipilih langsung dan belum diverifikasi dengan akun.

## Slide 9 — Validasi dan Responsivitas

- Nama tidak boleh kosong.
- Telepon 10–15 digit, tanda + opsional di awal.
- Alamat minimal 10 karakter.
- Layar lebar: keranjang di samping katalog.
- Layar sempit: keranjang setelah katalog; grid menyesuaikan area.

**Visual:** screenshot validasi dan tampilan ponsel berdampingan.

**Catatan pembicara:** Layout dua area aktif mulai lebar layar 1.050 piksel. Validasi telepon memeriksa format, bukan kepemilikan nomor.

## Slide 10 — Pengujian

- Analisis statis: flutter analyze.
- Tiga widget test: alur belanja, render awal ponsel, dan pagination/pencarian.
- Contoh assertion: total member Rp780.000 dan nomor RK-0001.
- Hasil eksekusi: lihat HASIL_PEMERIKSAAN.md.

**Visual:** cuplikan output pemeriksaan yang benar-benar dijalankan.

**Catatan pembicara:** Nyatakan hasil sesuai catatan pemeriksaan. Test render awal ponsel belum mencakup seluruh interaksi pada ponsel. Jangan mengklaim semua fitur atau platform telah diuji.

## Slide 11 — Demo Singkat

1. Tunjukkan katalog dan pergantian halaman.
2. Cari “Aruna”, lalu hapus pencarian.
3. Tambahkan satu Kursi Senja.
4. Buka checkout dan aktifkan member: Rp865.000 → Rp780.000.
5. Tekan Buat pesanan dengan form kosong untuk menunjukkan validasi.
6. Isi nama “Budi”, telepon “081234567890”, alamat “Jalan Melati nomor 12, Jakarta”.
7. Kirim dan tunjukkan konfirmasi serta keranjang kosong.

**Catatan pembicara:** Gunakan data contoh. Pesanan pertama pada sesi baru bernomor RK-0001; jika sudah melakukan demo sebelumnya, nomornya dapat berbeda. Siapkan screenshot cadangan jika live demo tidak memungkinkan.

## Slide 12 — Kesimpulan dan Pengembangan

- RuangKita menerapkan kontrol visual, event, form, dan perhitungan transaksi.
- Katalog serta checkout berjalan sebagai simulasi lokal.
- Batasan: belum ada penyimpanan pesanan dan pembayaran nyata.
- Pengembangan: database, akun/member, stok, histori, dan pengujian lebih luas.

**Catatan pembicara:** Tutup dengan hasil implementasi yang dapat ditunjukkan. Pisahkan fitur yang sudah tersedia dari rencana pengembangan.

## Panduan visual slide

Gunakan latar terang #F6F5F0, judul hijau #203D35, dan kartu putih agar selaras dengan aplikasi. Pilih rasio 16:9. Batasi isi menjadi sekitar 3–5 poin per slide, gunakan teks isi minimal sekitar 24 pt, dan tempatkan penjelasan panjang di catatan pembicara. Screenshot harus cukup besar agar kontrol yang dibahas terbaca.

## Pertanyaan yang mungkin muncul

**Apakah ini aplikasi e-commerce siap produksi?**  
Belum. Ini prototipe simulasi lokal tanpa backend, stok, dan pembayaran nyata.

**Mengapa menggunakan Map untuk keranjang?**  
Map memasangkan produk dengan jumlahnya sehingga penambahan dan perubahan kuantitas mudah dilakukan.

**Apakah data tetap ada ketika aplikasi dimulai ulang?**  
Katalog tetap karena berupa konstanta/aset, tetapi keranjang dan penghitung pesanan kembali ke kondisi awal.

**Mengapa menggunakan enum?**  
Enum membatasi pilihan kategori dan pembayaran pada nilai yang ditentukan program.

**Apakah member diverifikasi?**  
Belum. Checkbox hanya mendemonstrasikan percabangan diskon.

**Apakah dibuat dengan Visual Studio/Windows Forms?**  
Implementasinya Flutter/Dart. Jika soal mewajibkan Windows Forms C#/VB.NET, kesesuaian teknologi perlu dibicarakan berdasarkan ketentuan dosen.
