import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenu() => const [
    MenuItem(
      id: 'nasi-goreng',
      nama: 'Nasi Goreng Kampus',
      kategori: 'Makanan',
      harga: 18000,
      deskripsi: 'Nasi goreng gurih dengan telur, ayam, dan kerupuk.',
    ),
    MenuItem(
      id: 'ayam-geprek',
      nama: 'Ayam Geprek',
      kategori: 'Makanan',
      harga: 20000,
      deskripsi: 'Ayam renyah, sambal pilihan, dan nasi hangat.',
    ),
    MenuItem(
      id: 'soto-ayam',
      nama: 'Soto Ayam',
      kategori: 'Makanan',
      harga: 17000,
      deskripsi: 'Soto ayam berkuah segar dengan koya dan nasi.',
    ),
    MenuItem(
      id: 'mie-ayam',
      nama: 'Mie Ayam',
      kategori: 'Makanan',
      harga: 16000,
      deskripsi: 'Mie kenyal dengan ayam berbumbu dan sayuran.',
    ),
    MenuItem(
      id: 'es-teh',
      nama: 'Es Teh Lemon',
      kategori: 'Minuman',
      harga: 8000,
      deskripsi: 'Teh dingin segar dengan perasan lemon.',
    ),
    MenuItem(
      id: 'kopi-susu',
      nama: 'Kopi Susu',
      kategori: 'Minuman',
      harga: 12000,
      deskripsi: 'Kopi susu creamy untuk menemani belajar.',
    ),
    MenuItem(
      id: 'jus-alpukat',
      nama: 'Jus Alpukat',
      kategori: 'Minuman',
      harga: 14000,
      deskripsi: 'Alpukat segar diblender dengan susu.',
    ),
  ];
}
