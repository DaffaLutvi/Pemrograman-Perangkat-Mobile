import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kas/data/repositories/transaksi_repository.dart';
import 'package:nusa_kas/ui/kas/kas_view_model.dart';
import 'package:nusa_kas/ui/kas/tambah_transaksi_screen.dart';

Widget makeScreen(KasViewModel viewModel) {
  return MaterialApp(home: TambahTransaksiScreen(viewModel: viewModel));
}

void main() {
  testWidgets('menampilkan kolom dan tombol simpan', (tester) async {
    final viewModel = KasViewModel(TransaksiRepository());
    await tester.pumpWidget(makeScreen(viewModel));

    expect(find.byKey(keteranganFieldKey), findsOneWidget);
    expect(find.byKey(nominalFieldKey), findsOneWidget);
    expect(find.byKey(jenisFieldKey), findsOneWidget);
    expect(find.byKey(tombolSimpanKey), findsOneWidget);
  });

  testWidgets('validasi menolak form kosong', (tester) async {
    final viewModel = KasViewModel(TransaksiRepository());
    await tester.pumpWidget(makeScreen(viewModel));

    await tester.tap(find.byKey(tombolSimpanKey));
    await tester.pump();

    expect(find.text('Keterangan wajib diisi'), findsOneWidget);
    expect(find.text('Nominal wajib diisi'), findsOneWidget);
  });
}
