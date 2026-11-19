import 'models/transaksi.dart';

class KasCalculator {
  const KasCalculator();

  int hitungSaldo(List<Transaksi> transaksi) =>
      totalPemasukan(transaksi) - totalPengeluaran(transaksi);

  int totalPemasukan(List<Transaksi> transaksi) => transaksi
      .where((item) => item.jenis == JenisTransaksi.pemasukan)
      .fold(0, (total, item) => total + item.nominal);

  int totalPengeluaran(List<Transaksi> transaksi) => transaksi
      .where((item) => item.jenis == JenisTransaksi.pengeluaran)
      .fold(0, (total, item) => total + item.nominal);
}
