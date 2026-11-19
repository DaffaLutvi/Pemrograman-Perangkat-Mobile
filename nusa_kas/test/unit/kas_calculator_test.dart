import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/domain/kas_calculator.dart';
import 'package:nusa_kas/domain/models/transaksi.dart';
import 'package:nusa_kas/data/repositories/transaksi_repository.dart';
import 'package:nusa_kas/ui/kas/kas_view_model.dart';

Transaksi transaksi({
  required String id,
  required int nominal,
  required JenisTransaksi jenis,
}) {
  return Transaksi(
    id: id,
    keterangan: 'Keterangan $id',
    nominal: nominal,
    jenis: jenis,
    tanggal: DateTime(2026),
  );
}

void main() {
  const calculator = KasCalculator();

  test('daftar kosong menghasilkan semua nilai nol', () {
    expect(calculator.hitungSaldo([]), 0);
    expect(calculator.totalPemasukan([]), 0);
    expect(calculator.totalPengeluaran([]), 0);
  });

  test('menghitung total pemasukan', () {
    final data = [
      transaksi(id: '1', nominal: 100, jenis: JenisTransaksi.pemasukan),
      transaksi(id: '2', nominal: 250, jenis: JenisTransaksi.pemasukan),
    ];
    expect(calculator.totalPemasukan(data), 350);
  });

  test('menghitung total pengeluaran', () {
    final data = [
      transaksi(id: '1', nominal: 80, jenis: JenisTransaksi.pengeluaran),
      transaksi(id: '2', nominal: 20, jenis: JenisTransaksi.pengeluaran),
    ];
    expect(calculator.totalPengeluaran(data), 100);
  });

  test('menghitung saldo pemasukan dikurangi pengeluaran', () {
    final data = [
      transaksi(id: '1', nominal: 500, jenis: JenisTransaksi.pemasukan),
      transaksi(id: '2', nominal: 175, jenis: JenisTransaksi.pengeluaran),
    ];
    expect(calculator.hitungSaldo(data), 325);
  });

  test('menolak nominal nol', () {
    final viewModel = KasViewModel(TransaksiRepository());
    final result = viewModel.tambah(
      keterangan: 'Test',
      nominal: 0,
      jenis: JenisTransaksi.pemasukan,
    );
    expect(result, 'Nominal harus lebih dari nol');
  });

  test('menolak nominal negatif', () {
    final viewModel = KasViewModel(TransaksiRepository());
    final result = viewModel.tambah(
      keterangan: 'Test',
      nominal: -10,
      jenis: JenisTransaksi.pemasukan,
    );
    expect(result, 'Nominal harus lebih dari nol');
  });

  test('menolak pengeluaran melebihi saldo', () {
    final viewModel = KasViewModel(TransaksiRepository());
    viewModel.tambah(
      keterangan: 'Kas',
      nominal: 100,
      jenis: JenisTransaksi.pemasukan,
    );
    final result = viewModel.tambah(
      keterangan: 'Alat',
      nominal: 101,
      jenis: JenisTransaksi.pengeluaran,
    );
    expect(result, 'Pengeluaran melebihi saldo');
  });

  test('mengizinkan pengeluaran tepat sama dengan saldo', () {
    final viewModel = KasViewModel(TransaksiRepository());
    viewModel.tambah(
      keterangan: 'Kas',
      nominal: 100,
      jenis: JenisTransaksi.pemasukan,
    );
    final result = viewModel.tambah(
      keterangan: 'Alat',
      nominal: 100,
      jenis: JenisTransaksi.pengeluaran,
    );
    expect(result, isNull);
    expect(viewModel.saldo, 0);
  });
}
