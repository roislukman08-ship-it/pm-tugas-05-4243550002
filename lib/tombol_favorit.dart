import 'package:material_ui/material_ui.dart';

/// Tombol hati kecil. Hanya widget ini yang menyimpan state (_favorit),
/// sehingga saat ditekan hanya tombol ini yang dibangun ulang.
class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _ubah() {
    setState(() => _favorit = !_favorit);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _favorit
                ? '${widget.namaMenu} ditambahkan ke favorit'
                : '${widget.namaMenu} dihapus dari favorit',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _favorit ? 'Hapus dari favorit' : 'Tandai favorit',
      onPressed: _ubah,
      icon: Icon(
        _favorit ? Icons.favorite : Icons.favorite_border,
        color: _favorit ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }
}