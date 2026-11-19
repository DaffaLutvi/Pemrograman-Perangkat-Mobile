import 'package:flutter/foundation.dart';

import '../../data/repositories/transaksi_repository.dart';
import '../../domain/kas_calculator.dart';
import '../../domain/models/transaksi.dart';

class KasViewModel extends ChangeNotifier {
  KasViewModel(
    this._repository, {
    this._calculator = const KasCalculator(),
  });

  final TransaksiRepository _repository;
  final KasCalculator _calculator;
  int _nextId = 1;

  List<Transaksi> get transaksi => _repository.getAll();
  int get saldo => _calculator.hitungSaldo(transaksi);
  int get totalPemasukan => _calculator.totalPemasukan(transaksi);
  int get totalPengeluaran => _calculator.totalPengeluaran(transaksi);

  String? tambah({
    required String keterangan,
    required int nominal,
    required JenisTransaksi jenis,
  }) {
    if (nominal <= 0) return 'Nominal harus lebih dari nol';
    if (jenis == JenisTransaksi.pengeluaran && nominal > saldo) {
      return 'Pengeluaran melebihi saldo';
    }

    _repository.tambah(
      Transaksi(
        id: 'transaksi-$_nextId',
        keterangan: keterangan,
        nominal: nominal,
        jenis: jenis,
        tanggal: DateTime.now(),
      ),
    );
    _nextId++;
    notifyListeners();
    return null;
  }

  void hapus(String id) {
    _repository.hapus(id);
    notifyListeners();
  }
}
