import 'package:material_ui/material_ui.dart';

import 'kartu_menu.dart';
import 'menu.dart';

void main() => runApp(const MenuUmkmApp());

class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  // Satu-satunya warna yang ditulis langsung; semua warna lain dari tema.
  static const Color _warnaDasar = Color(0xFFB5541C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kedai Gomak Medan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _warnaDasar),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _warnaDasar,
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanMenu(),
    );
  }
}

/// Halaman utama. Stateless karena tidak menyimpan data yang berubah.
class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Kedai Gomak Medan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Bagian kepala: gambar, nama usaha, deskripsi singkat
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/header.jpg',
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: double.infinity,
                height: 180,
                color: skema.primaryContainer,
                alignment: Alignment.center,
                child: Icon(
                  Icons.restaurant,
                  size: 64,
                  color: skema.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Kedai Gomak Medan', style: teks.headlineSmall),
          const SizedBox(height: 4),
          Text(
            'Kedai keluarga yang menyajikan masakan khas Medan '
            'dengan bumbu rumahan sejak 2015.',
            style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () =>
                    _tampilkanPesan(context, 'Pesanan dikirim ke dapur'),
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Pesan Sekarang'),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    _tampilkanPesan(context, 'Membuka peta lokasi'),
                icon: const Icon(Icons.map_outlined),
                label: const Text('Lihat Lokasi'),
              ),
              TextButton.icon(
                onPressed: () =>
                    _tampilkanPesan(context, 'Tautan kedai dibagikan'),
                icon: const Icon(Icons.share_outlined),
                label: const Text('Bagikan'),
              ),
            ],
          ),

          // Bagian kontak: Card + ListTile (4 baris)
          const SizedBox(height: 16),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.phone_outlined),
                  title: Text('+62 812-0000-0000'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.email_outlined),
                  title: Text('halo@kedaigomak.example'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.location_on_outlined),
                  title: Text('Jl. Dr. Mansur No. 10, Medan'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.schedule_outlined),
                  title: Text('Buka setiap hari, 08.00-21.00 WIB'),
                ),
              ],
            ),
          ),

          // Daftar menu
          const SizedBox(height: 24),
          Text('Daftar Menu', style: teks.titleLarge),
          const SizedBox(height: 8),
          for (final m in daftarMenu)
            KartuMenu(nama: m.nama, harga: m.harga, kategori: m.kategori),
        ],
      ),
    );
  }
}