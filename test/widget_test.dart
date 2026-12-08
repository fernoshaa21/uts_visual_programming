import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_pemrograman_visual/main.dart';

void main() {
  testWidgets('Katalog dapat dicari dan barang masuk keranjang', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1440, 1100));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const ShopApp());
    expect(find.text('Kursi Senja'), findsOneWidget);
    await tester.tap(find.byTooltip('Tambah Kursi Senja ke keranjang'));
    await tester.pumpAndSettle();
    expect(find.text('1 item'), findsWidgets);
    await tester.enterText(find.byType(TextField), 'Aruna');
    await tester.pumpAndSettle();
    expect(find.text('Lampu Aruna'), findsOneWidget);
    expect(find.text('1 produk pilihan'), findsOneWidget);
    await tester.tap(find.text('Lanjut checkout  →'));
    await tester.pumpAndSettle();
    expect(find.text('Selesaikan pesanan'), findsOneWidget);
    expect(find.text('Rp 865.000'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('Rp 780.000'), findsOneWidget);
    await tester.tap(find.text('Buat pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Nama wajib diisi'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Budi');
    await tester.enterText(fields.at(1), '081234567890');
    await tester.enterText(fields.at(2), 'Jalan Melati nomor 12, Jakarta');
    await tester.tap(find.text('Buat pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan berhasil dibuat!'), findsOneWidget);
    expect(find.textContaining('RK-0001'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('Tampilan ponsel tidak overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const ShopApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
  testWidgets('Pagination 50 produk, 10 per halaman dan reset filter', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1440, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const ShopApp());
    await tester.pumpAndSettle();
    expect(products.length, 50);
    expect(products.map((p) => p.name).toSet().length, 50);
    expect(find.byType(ProductPhoto), findsNWidgets(10));
    expect(find.text('Menampilkan 1–10 dari 50 produk'), findsOneWidget);
    await tester.ensureVisible(find.byTooltip('Halaman berikutnya'));
    await tester.tap(find.byTooltip('Halaman berikutnya'));
    await tester.pumpAndSettle();
    expect(find.text('Menampilkan 11–20 dari 50 produk'), findsOneWidget);
    expect(find.byType(ProductPhoto), findsNWidgets(10));
    await tester.tap(find.widgetWithText(ChoiceChip, '5'));
    await tester.pumpAndSettle();
    expect(find.text('Menampilkan 41–50 dari 50 produk'), findsOneWidget);
    expect(find.byType(ProductPhoto), findsNWidgets(10));
    expect(
      tester
          .widget<IconButton>(
            find.byWidgetPredicate(
              (w) => w is IconButton && w.tooltip == 'Halaman berikutnya',
            ),
          )
          .onPressed,
      isNull,
    );
    await tester.ensureVisible(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Aruna');
    await tester.pumpAndSettle();
    expect(find.text('Menampilkan 1–1 dari 1 produk'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'tidak ada produk');
    await tester.pumpAndSettle();
    expect(
      find.text('Produk tidak ditemukan. Coba kata kunci lain.'),
      findsOneWidget,
    );
    expect(find.byTooltip('Halaman berikutnya'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
