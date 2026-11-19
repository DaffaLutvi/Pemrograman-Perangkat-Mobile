import 'package:flutter/material.dart';

import '../../domain/models/transaksi.dart';
import 'kas_view_model.dart';
import 'tambah_transaksi_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.viewModel});

  final KasViewModel viewModel;

  String _formatRupiah(int value) {
    final digits = value.abs().toString();
    final parts = <String>[];
    var remaining = digits;
    while (remaining.length > 3) {
      parts.insert(0, remaining.substring(remaining.length - 3));
      remaining = remaining.substring(0, remaining.length - 3);
    }
    parts.insert(0, remaining);
    return 'Rp ${value < 0 ? '-' : ''}${parts.join('.')}';
  }

  String _formatTanggal(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF087F68);
    const background = Color(0xFFF4F7F6);

    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, _) {
        final transactions = viewModel.transaksi;
        return Scaffold(
          backgroundColor: background,
          appBar: AppBar(
            backgroundColor: background,
            titleSpacing: 20,
            title: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: primary,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 11),
                const Text(
                  'NusaKas',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
                ),
              ],
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: _SaldoCard(
                  saldo: _formatRupiah(viewModel.saldo),
                  pemasukan: _formatRupiah(viewModel.totalPemasukan),
                  pengeluaran: _formatRupiah(viewModel.totalPengeluaran),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Transaksi terbaru',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F302D),
                        ),
                      ),
                    ),
                    if (transactions.isNotEmpty)
                      Text(
                        '${transactions.length} transaksi',
                        style: const TextStyle(
                          color: Color(0xFF71807C),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: transactions.isEmpty
                    ? const _EmptyTransactions()
                    : ListView.separated(
                        key: const Key('daftar_transaksi'),
                        padding: const EdgeInsets.fromLTRB(20, 2, 20, 100),
                        itemCount: transactions.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = transactions[index];
                          final isIncome =
                              item.jenis == JenisTransaksi.pemasukan;
                          final color = isIncome
                              ? const Color(0xFF16866F)
                              : const Color(0xFFD45D56);
                          return Dismissible(
                            key: Key(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD45D56),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.white,
                              ),
                            ),
                            onDismissed: (_) => viewModel.hapus(item.id),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: const Color(0xFFE9EFED),
                                ),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                leading: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: color.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    isIncome
                                        ? Icons.south_west_rounded
                                        : Icons.north_east_rounded,
                                    color: color,
                                    size: 21,
                                  ),
                                ),
                                title: Text(
                                  item.keterangan,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF263632),
                                  ),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    _formatTanggal(item.tanggal),
                                    style: const TextStyle(
                                      color: Color(0xFF899590),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                trailing: Text(
                                  '${isIncome ? '+' : '-'}${_formatRupiah(item.nominal)}',
                                  style: TextStyle(
                                    color: color,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            key: const Key('tambah_transaksi'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TambahTransaksiScreen(viewModel: viewModel),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('Tambah transaksi'),
          ),
        );
      },
    );
  }
}

class _SaldoCard extends StatelessWidget {
  const _SaldoCard({
    required this.saldo,
    required this.pemasukan,
    required this.pengeluaran,
  });

  final String saldo;
  final String pemasukan;
  final String pengeluaran;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF087F68), Color(0xFF075C52)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF087F68).withValues(alpha: 0.2),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'TOTAL SALDO',
                  style: TextStyle(
                    color: Color(0xFFD2EEE7),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Icon(
                Icons.more_horiz_rounded,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            saldo,
            key: const Key('saldo'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _SaldoRingkasan(
                  label: 'Pemasukan',
                  nominal: pemasukan,
                  icon: Icons.call_received_rounded,
                  keyName: 'total_pemasukan',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SaldoRingkasan(
                  label: 'Pengeluaran',
                  nominal: pengeluaran,
                  icon: Icons.call_made_rounded,
                  keyName: 'total_pengeluaran',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SaldoRingkasan extends StatelessWidget {
  const _SaldoRingkasan({
    required this.label,
    required this.nominal,
    required this.icon,
    required this.keyName,
  });

  final String label;
  final String nominal;
  final IconData icon;
  final String keyName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: const Color(0xFFD2EEE7)),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFD2EEE7),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            nominal,
            key: Key(keyName),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: const Color(0xFFE5F2EF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Icon(
                Icons.receipt_long_rounded,
                size: 34,
                color: Color(0xFF16866F),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Belum ada transaksi',
              style: TextStyle(
                color: Color(0xFF263632),
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Catat pemasukan atau pengeluaran pertamamu dengan menekan tombol di bawah.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF899590),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
