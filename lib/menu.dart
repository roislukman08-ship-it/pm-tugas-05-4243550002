/// Data satu menu kuliner.
class Menu {
  const Menu({
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final int harga;
  final String kategori;
}

const List<Menu> daftarMenu = [
  Menu(nama: 'Mie Gomak', harga: 22000, kategori: 'Makanan Utama'),
  Menu(nama: 'Soto Medan', harga: 18000, kategori: 'Makanan Utama'),
  Menu(nama: 'Lontong Medan', harga: 16000, kategori: 'Makanan Utama'),
  Menu(nama: 'Bika Ambon', harga: 12000, kategori: 'Camilan'),
  Menu(nama: 'Es Teh Susu', harga: 8000, kategori: 'Minuman'),
];