import '../../domain/models/transaksi.dart';

class TransaksiRepository {
  final List<Transaksi> _items = [];

  List<Transaksi> getAll() => List<Transaksi>.unmodifiable(_items);

  void tambah(Transaksi transaksi) => _items.insert(0, transaksi);

  void hapus(String id) {
    _items.removeWhere((item) => item.id == id);
  }
}
