import 'package:material_ui/material_ui.dart';

import 'tombol_favorit.dart';

/// Mengubah 22000 menjadi "Rp22.000".
String _formatRupiah(int nilai) {
  final digit = nilai.toString();
  final hasil = StringBuffer();
  for (var i = 0; i < digit.length; i++) {
    if (i > 0 && (digit.length - i) % 3 == 0) hasil.write('.');
    hasil.write(digit[i]);
  }
  return 'Rp$hasil';
}

/// Kartu satu menu. Stateless: tampilannya hanya bergantung pada parameter.
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final int harga;
  final String kategori;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        title: Text(nama, style: teks.titleMedium),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(_formatRupiah(harga), style: teks.bodyMedium),
              Chip(label: Text(kategori)),
            ],
          ),
        ),
        trailing: TombolFavorit(namaMenu: nama),
      ),
    );
  }
}