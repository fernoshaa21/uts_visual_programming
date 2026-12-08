import 'package:flutter/material.dart';

void main() => runApp(const ShopApp());

const shippingCost = 15000;
const memberDiscount = 0.10;
const ink = Color(0xFF203D35);
const paper = Color(0xFFF6F5F0);

enum Category { semua, furnitur, dekorasi, pencahayaan, dapur }

enum Payment { transfer, cod }

class Product {
  final String name, caption, imagePath;
  final int price;
  final Category category;
  final IconData icon;
  final Color color;
  const Product(
    this.name,
    this.caption,
    this.price,
    this.category,
    this.icon,
    this.color,
    this.imagePath,
  );
}

const products = [
  Product(
    'Kursi Senja',
    'Koleksi rumah · 1 unit',
    850000,
    Category.furnitur,
    Icons.chair_alt_rounded,
    Color(0xFFE8DDCA),
    'assets/products/14.webp',
  ),
  Product(
    'Lampu Aruna',
    'Koleksi rumah · 1 unit',
    325000,
    Category.pencahayaan,
    Icons.lightbulb_rounded,
    Color(0xFFE8DDCA),
    'assets/products/47.webp',
  ),
  Product(
    'Pot Terakota',
    'Koleksi rumah · 1 unit',
    75000,
    Category.dekorasi,
    Icons.local_florist_rounded,
    Color(0xFFE8DDCA),
    'assets/products/46.webp',
  ),
  Product(
    'Sofa Teduh',
    'Koleksi rumah · 1 unit',
    12500000,
    Category.furnitur,
    Icons.chair_alt_rounded,
    Color(0xFFE8DDCA),
    'assets/products/12.webp',
  ),
  Product(
    'Nakas Ceri',
    'Koleksi rumah · 1 unit',
    1500000,
    Category.furnitur,
    Icons.chair_alt_rounded,
    Color(0xFFE8DDCA),
    'assets/products/13.webp',
  ),
  Product(
    'Tempat Tidur Nala',
    'Koleksi rumah · 1 unit',
    9500000,
    Category.furnitur,
    Icons.chair_alt_rounded,
    Color(0xFFE8DDCA),
    'assets/products/11.webp',
  ),
  Product(
    'Bingkai Keluarga',
    'Koleksi rumah · 1 unit',
    150000,
    Category.dekorasi,
    Icons.local_florist_rounded,
    Color(0xFFE8DDCA),
    'assets/products/44.webp',
  ),
  Product(
    'Tanaman Hias Mini',
    'Koleksi rumah · 1 unit',
    200000,
    Category.dekorasi,
    Icons.local_florist_rounded,
    Color(0xFFE8DDCA),
    'assets/products/45.webp',
  ),
  Product(
    'Ayunan Hias',
    'Koleksi rumah · 1 unit',
    300000,
    Category.dekorasi,
    Icons.local_florist_rounded,
    Color(0xFFE8DDCA),
    'assets/products/43.webp',
  ),
  Product(
    'Kabinet Cermin',
    'Koleksi rumah · 1 unit',
    4000000,
    Category.furnitur,
    Icons.chair_alt_rounded,
    Color(0xFFE8DDCA),
    'assets/products/15.webp',
  ),
  Product(
    'Spatula Bambu',
    'Koleksi rumah · 1 unit',
    40000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/48.webp',
  ),
  Product(
    'Cangkir Aluminium',
    'Koleksi rumah · 1 unit',
    30000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/49.webp',
  ),
  Product(
    'Pengocok Adonan',
    'Koleksi rumah · 1 unit',
    50000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/50.webp',
  ),
  Product(
    'Blender Dapur',
    'Koleksi rumah · 1 unit',
    200000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/51.webp',
  ),
  Product(
    'Wajan Baja',
    'Koleksi rumah · 1 unit',
    150000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/52.webp',
  ),
  Product(
    'Talenan Kayu',
    'Koleksi rumah · 1 unit',
    65000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/53.webp',
  ),
  Product(
    'Pemeras Jeruk',
    'Koleksi rumah · 1 unit',
    45000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/54.webp',
  ),
  Product(
    'Pemotong Telur',
    'Koleksi rumah · 1 unit',
    35000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/55.webp',
  ),
  Product(
    'Kompor Elektrik',
    'Koleksi rumah · 1 unit',
    250000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/56.webp',
  ),
  Product(
    'Saringan Halus',
    'Koleksi rumah · 1 unit',
    50000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/57.webp',
  ),
  Product(
    'Garpu Makan',
    'Koleksi rumah · 1 unit',
    20000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/58.webp',
  ),
  Product(
    'Gelas Bening',
    'Koleksi rumah · 1 unit',
    25000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/59.webp',
  ),
  Product(
    'Parutan Dapur',
    'Koleksi rumah · 1 unit',
    55000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/60.webp',
  ),
  Product(
    'Blender Tangan',
    'Koleksi rumah · 1 unit',
    175000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/61.webp',
  ),
  Product(
    'Cetakan Es',
    'Koleksi rumah · 1 unit',
    30000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/62.webp',
  ),
  Product(
    'Ayakan Dapur',
    'Koleksi rumah · 1 unit',
    40000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/63.webp',
  ),
  Product(
    'Pisau Dapur',
    'Koleksi rumah · 1 unit',
    75000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/64.webp',
  ),
  Product(
    'Kotak Bekal',
    'Koleksi rumah · 1 unit',
    65000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/65.webp',
  ),
  Product(
    'Microwave',
    'Koleksi rumah · 1 unit',
    450000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/66.webp',
  ),
  Product(
    'Rak Cangkir',
    'Koleksi rumah · 1 unit',
    80000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/67.webp',
  ),
  Product(
    'Wajan Serbaguna',
    'Koleksi rumah · 1 unit',
    125000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/68.webp',
  ),
  Product(
    'Piring Makan',
    'Koleksi rumah · 1 unit',
    20000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/69.webp',
  ),
  Product(
    'Penjepit Masak',
    'Koleksi rumah · 1 unit',
    35000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/70.webp',
  ),
  Product(
    'Panci Tutup Kaca',
    'Koleksi rumah · 1 unit',
    200000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/71.webp',
  ),
  Product(
    'Sutil Berlubang',
    'Koleksi rumah · 1 unit',
    45000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/72.webp',
  ),
  Product(
    'Rak Bumbu',
    'Koleksi rumah · 1 unit',
    100000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/73.webp',
  ),
  Product(
    'Sendok Makan',
    'Koleksi rumah · 1 unit',
    25000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/74.webp',
  ),
  Product(
    'Nampan Saji',
    'Koleksi rumah · 1 unit',
    85000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/75.webp',
  ),
  Product(
    'Penggilas Adonan',
    'Koleksi rumah · 1 unit',
    60000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/76.webp',
  ),
  Product(
    'Pengupas Sayur',
    'Koleksi rumah · 1 unit',
    30000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/77.webp',
  ),
  Product(
    'Spatula Bambu — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    76000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/48.webp',
  ),
  Product(
    'Cangkir Aluminium — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    57000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/49.webp',
  ),
  Product(
    'Garpu Makan — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    38000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/58.webp',
  ),
  Product(
    'Gelas Bening — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    48000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/59.webp',
  ),
  Product(
    'Cetakan Es — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    57000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/62.webp',
  ),
  Product(
    'Kotak Bekal — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    124000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/65.webp',
  ),
  Product(
    'Piring Makan — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    38000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/69.webp',
  ),
  Product(
    'Sendok Makan — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    48000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/74.webp',
  ),
  Product(
    'Nampan Saji — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    162000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/75.webp',
  ),
  Product(
    'Pengupas Sayur — Paket 2',
    'Paket isi 2 · Foto menunjukkan 1 unit',
    57000,
    Category.dapur,
    Icons.kitchen_rounded,
    Color(0xFFE8DDCA),
    'assets/products/77.webp',
  ),
];

String rupiah(num n) =>
    'Rp ${n.round().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
String label(Category c) => switch (c) {
  Category.semua => 'Semua',
  Category.dapur => 'Dapur',
  Category.furnitur => 'Furnitur',
  Category.dekorasi => 'Dekorasi',
  Category.pencahayaan => 'Pencahayaan',
};

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'RuangKita — Rumah yang bercerita',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(seedColor: ink, primary: ink),
      fontFamily: 'Arial',
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    ),
    home: const ShopPage(),
  );
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});
  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  Category category = Category.semua;
  String query = '';
  static const pageSize = 10;
  int currentPage = 0;
  final searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  final Map<Product, int> cart = {};
  int orderCount = 0;
  int get count => cart.values.fold(0, (a, b) => a + b);
  int get subtotal => cart.entries.fold(0, (a, e) => a + e.key.price * e.value);
  void add(Product p) {
    setState(() => cart[p] = (cart[p] ?? 0) + 1);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${p.name} ditambahkan ke keranjang'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void about() => showAboutDialog(
    context: context,
    applicationName: 'RuangKita',
    applicationVersion: '1.0 · Demo UTS',
    children: [
      const Text(
        'Toko perlengkapan rumah dengan data statis. Seluruh pesanan dan pembayaran merupakan simulasi dan akan direset ketika aplikasi dimulai ulang.',
      ),
    ],
  );
  Future<void> checkout() async {
    if (cart.isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Keranjang masih kosong'),
          content: const Text('Pilih produk favoritmu terlebih dahulu.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: const Text('Mulai belanja'),
            ),
          ],
        ),
      );
      return;
    }
    final success = await showDialog<bool>(
      context: context,
      builder: (_) => CheckoutDialog(items: Map.of(cart)),
    );
    if (success == true && mounted) {
      setState(() {
        cart.clear();
        orderCount++;
      });
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          icon: const Icon(Icons.check_circle_outline, color: ink, size: 48),
          title: const Text('Pesanan berhasil dibuat!'),
          content: Text(
            'Nomor pesanan RK-${orderCount.toString().padLeft(4, '0')}\n\nTerima kasih sudah berbelanja. Ini adalah simulasi; tidak ada pembayaran atau pengiriman nyata.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(c),
              child: const Text('Kembali belanja'),
            ),
          ],
        ),
      );
    }
  }

  Widget cartPanel() => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFE5E7DF)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Icon(Icons.shopping_bag_outlined),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Keranjangmu',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            Text('$count item', style: const TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 22),
        if (cart.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: Column(
                children: [
                  Icon(
                    Icons.shopping_basket_outlined,
                    size: 44,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('Ruang untuk pilihanmu'),
                  SizedBox(height: 6),
                  Text(
                    'Tambahkan produk yang kamu suka.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ...cart.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: e.key.color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SizedBox(
                    width: 32,
                    height: 32,
                    child: ProductPhoto(product: e.key),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.key.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        rupiah(e.key.price),
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Kurangi ${e.key.name}',
                  onPressed: () => setState(() {
                    if (e.value == 1) {
                      cart.remove(e.key);
                    } else {
                      cart[e.key] = e.value - 1;
                    }
                  }),
                  icon: const Icon(Icons.remove_circle_outline, size: 18),
                ),
                Text('${e.value}'),
                IconButton(
                  tooltip: 'Tambah ${e.key.name}',
                  onPressed: () => setState(() => cart[e.key] = e.value + 1),
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Subtotal'),
            Text(
              rupiah(subtotal),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Ongkir dan diskon dihitung saat checkout.',
          style: TextStyle(fontSize: 11, color: Colors.grey),
        ),
        const SizedBox(height: 22),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: checkout,
            child: const Text('Lanjut checkout  →'),
          ),
        ),
        const SizedBox(height: 14),
        const Center(
          child: Text(
            'Data statis · Transaksi simulasi',
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ),
      ],
    ),
  );
  @override
  Widget build(BuildContext context) {
    final filtered = products
        .where(
          (p) =>
              (category == Category.semua || p.category == category) &&
              p.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    final pageCount = (filtered.length / pageSize).ceil();
    final pageItems = filtered
        .skip(currentPage * pageSize)
        .take(pageSize)
        .toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: paper,
        toolbarHeight: 84,
        centerTitle: false,
        title: const Row(
          children: [
            Icon(Icons.other_houses_outlined, color: ink, size: 30),
            SizedBox(width: 10),
            Text(
              'ruangkita',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
                color: ink,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Menu',
            onSelected: (v) {
              if (v == 'collection') {
                setState(() {
                  category = Category.semua;
                  query = '';
                  currentPage = 0;
                  searchController.clear();
                });
              } else if (v == 'about') {
                about();
              } else {
                setState(cart.clear);
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'collection',
                child: Text('Semua koleksi'),
              ),
              const PopupMenuItem(
                value: 'about',
                child: Text('Tentang aplikasi'),
              ),
              const PopupMenuItem(
                value: 'clear',
                child: Text('Kosongkan keranjang'),
              ),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 1050;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth > 700 ? 40 : 20,
              vertical: 18,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: ink,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CURATED FOR YOUR EVERYDAY',
                                  style: TextStyle(
                                    color: Color(0xFFBCD0AE),
                                    fontSize: 11,
                                    letterSpacing: 2,
                                  ),
                                ),
                                SizedBox(height: 18),
                                Text(
                                  'Ruang nyaman,\ncerita yang baru.',
                                  style: TextStyle(
                                    fontSize: 38,
                                    height: 1.15,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Pilihan sederhana untuk rumah yang terasa lebih kamu.',
                                  style: TextStyle(
                                    color: Color(0xFFD0DAD2),
                                    height: 1.5,
                                  ),
                                ),
                                SizedBox(height: 22),
                                Chip(
                                  label: Text(
                                    'Diskon member 10% saat checkout',
                                  ),
                                  avatar: Icon(
                                    Icons.local_offer_outlined,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (constraints.maxWidth > 700)
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 40),
                              child: Icon(
                                Icons.chair_rounded,
                                size: 160,
                                color: Color(0xFFBEC7A5),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Temukan favoritmu',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: ink,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Detail kecil, perubahan besar untuk rumahmu.',
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 22),
                              TextField(
                                controller: searchController,
                                onChanged: (v) => setState(() {
                                  query = v;
                                  currentPage = 0;
                                }),
                                decoration: const InputDecoration(
                                  hintText: 'Cari nama produk...',
                                  prefixIcon: Icon(Icons.search),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: Category.values
                                    .map(
                                      (c) => ChoiceChip(
                                        label: Text(label(c)),
                                        selected: category == c,
                                        onSelected: (_) => setState(() {
                                          category = c;
                                          currentPage = 0;
                                        }),
                                      ),
                                    )
                                    .toList(),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                '${filtered.length} produk pilihan',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (filtered.isEmpty)
                                const Padding(
                                  padding: EdgeInsets.all(32),
                                  child: Text(
                                    'Produk tidak ditemukan. Coba kata kunci lain.',
                                  ),
                                ),
                              LayoutBuilder(
                                builder: (_, box) {
                                  final cols = box.maxWidth > 730
                                      ? 3
                                      : box.maxWidth > 420
                                      ? 2
                                      : 1;
                                  return GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: pageItems.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: cols,
                                          mainAxisExtent: 380,
                                          crossAxisSpacing: 16,
                                          mainAxisSpacing: 16,
                                        ),
                                    itemBuilder: (_, i) {
                                      final p = pageItems[i];
                                      return Container(
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 156,
                                              width: double.infinity,
                                              color: p.color,
                                              child: Stack(
                                                children: [
                                                  Positioned.fill(
                                                    child: ProductPhoto(
                                                      product: p,
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 12,
                                                    left: 12,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                            vertical: 4,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white
                                                            .withValues(
                                                              alpha: .7,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              5,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        label(p.category),
                                                        style: const TextStyle(
                                                          fontSize: 10,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(16),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    p.name,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    p.caption,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 11,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 14),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          rupiah(p.price),
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: ink,
                                                              ),
                                                        ),
                                                      ),
                                                      IconButton.filled(
                                                        tooltip:
                                                            'Tambah ${p.name} ke keranjang',
                                                        onPressed: () => add(p),
                                                        icon: const Icon(
                                                          Icons.add,
                                                          size: 19,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                              if (pageCount > 0) ...[
                                const SizedBox(height: 24),
                                Text(
                                  'Menampilkan ${currentPage * pageSize + 1}–${currentPage * pageSize + pageItems.length} dari ${filtered.length} produk',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    IconButton(
                                      tooltip: 'Halaman sebelumnya',
                                      onPressed: currentPage > 0
                                          ? () => setState(() => currentPage--)
                                          : null,
                                      icon: const Icon(Icons.chevron_left),
                                    ),
                                    ...List.generate(
                                      pageCount,
                                      (index) => ChoiceChip(
                                        label: Text('${index + 1}'),
                                        selected: currentPage == index,
                                        onSelected: (_) =>
                                            setState(() => currentPage = index),
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: 'Halaman berikutnya',
                                      onPressed: currentPage + 1 < pageCount
                                          ? () => setState(() => currentPage++)
                                          : null,
                                      icon: const Icon(Icons.chevron_right),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (wide) ...[
                          const SizedBox(width: 28),
                          SizedBox(width: 350, child: cartPanel()),
                        ],
                      ],
                    ),
                    if (!wide) ...[const SizedBox(height: 24), cartPanel()],
                    const SizedBox(height: 36),
                    const Divider(),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 18),
                      child: Text(
                        'ruangkita  /  Dipilih dengan hati, untuk setiap sudut rumah.\nProyek UTS Pemrograman Visual · Katalog & transaksi simulasi',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          height: 1.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CheckoutDialog extends StatefulWidget {
  final Map<Product, int> items;
  const CheckoutDialog({super.key, required this.items});
  @override
  State<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<CheckoutDialog> {
  final form = GlobalKey<FormState>();
  bool member = false;
  Payment payment = Payment.transfer;
  @override
  Widget build(BuildContext context) {
    final subtotal = widget.items.entries.fold(
      0,
      (int total, e) => total + e.key.price * e.value,
    );
    final discount = member ? (subtotal * memberDiscount).round() : 0;
    final total = subtotal - discount + shippingCost;
    return AlertDialog(
      title: const Text('Selesaikan pesanan'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Form(
            key: form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Informasi penerima',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Nama lengkap'),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Nama wajib diisi' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Nomor telepon'),
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                      RegExp(r'^\+?[0-9]{10,15}$').hasMatch((v ?? '').trim())
                      ? null
                      : 'Masukkan 10–15 digit nomor telepon',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Alamat pengiriman',
                  ),
                  maxLines: 2,
                  validator: (v) => (v ?? '').trim().length < 10
                      ? 'Masukkan alamat lengkap (minimal 10 karakter)'
                      : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<Payment>(
                  isExpanded: true,
                  initialValue: payment,
                  decoration: const InputDecoration(
                    labelText: 'Metode pembayaran',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: Payment.transfer,
                      child: Text('Transfer bank (simulasi)'),
                    ),
                    DropdownMenuItem(
                      value: Payment.cod,
                      child: Text('Bayar di tempat (simulasi)'),
                    ),
                  ],
                  onChanged: (v) => setState(() => payment = v!),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Saya member RuangKita'),
                  subtitle: const Text('Dapatkan diskon 10%'),
                  value: member,
                  onChanged: (v) => setState(() => member = v!),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const Divider(),
                ...widget.items.entries.map(
                  (e) => summary(
                    '${e.key.name} × ${e.value}',
                    e.key.price * e.value,
                  ),
                ),
                const Divider(),
                summary('Subtotal', subtotal),
                summary('Diskon member', -discount),
                summary('Ongkir', shippingCost),
                const Divider(),
                summary('Total pembayaran', total),
                const SizedBox(height: 8),
                const Text(
                  'Demo lokal: data penerima tidak disimpan.',
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            if (form.currentState!.validate()) Navigator.pop(context, true);
          },
          child: const Text('Buat pesanan'),
        ),
      ],
    );
  }

  Widget summary(String label, int amount) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
        Text(
          rupiah(amount),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}

class ProductPhoto extends StatelessWidget {
  final Product product;
  const ProductPhoto({super.key, required this.product});
  @override
  Widget build(BuildContext context) => Image.asset(
    product.imagePath,
    fit: BoxFit.contain,
    semanticLabel: product.name,
    errorBuilder: (_, error, stack) =>
        Center(child: Icon(product.icon, color: ink, size: 60)),
  );
}
