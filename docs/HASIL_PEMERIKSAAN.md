# Hasil Pemeriksaan Project

Tanggal: 8 Desember 2026 (Asia/Jakarta). Pemeriksaan dijalankan pada repository lokal saat dokumentasi disusun.

| Perintah | Hasil aktual |
|---|---|
| `flutter analyze` | Exit code 0; `No issues found!` |
| `flutter test` | Exit code 0; `All tests passed!`, 3 test lulus |

## Cakupan widget test

1. **Katalog dapat dicari dan barang masuk keranjang**: tambah Kursi Senja, cari Aruna, buka checkout, periksa Rp865.000 sebelum diskon dan Rp780.000 setelah member aktif, tampilkan validasi nama kosong, isi form, dan periksa konfirmasi RK-0001.
2. **Tampilan ponsel tidak overflow**: render awal pada ukuran 390 × 844 dan periksa tidak ada exception yang ditangkap test.
3. **Pagination 50 produk, 10 per halaman dan reset filter**: periksa jumlah/nama unik, 10 gambar pada halaman, perpindahan halaman kedua dan kelima, tombol berikutnya nonaktif di akhir, reset halaman saat pencarian, serta hasil pencarian kosong.

Analisis statis dan widget test tidak membuktikan aplikasi sudah diuji pada seluruh perangkat, seluruh platform, atau semua jalur interaksi. Pengujian manual tambahan dalam draf makalah belum dijalankan sebagai bagian dari tugas dokumentasi ini. Screenshot aplikasi belum dibuat.
