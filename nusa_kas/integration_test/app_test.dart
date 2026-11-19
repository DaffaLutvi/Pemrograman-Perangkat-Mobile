import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nusa_kas/main.dart';
import 'package:nusa_kas/ui/kas/tambah_transaksi_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('menambah dua transaksi lalu memeriksa saldo', (tester) async {
    await tester.pumpWidget(const NusaKasApp());

    await tester.tap(find.byKey(const Key('tambah_transaksi')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(keteranganFieldKey), 'Iuran kas');
    await tester.enterText(find.byKey(nominalFieldKey), '100');
    await tester.tap(find.byKey(tombolSimpanKey));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('saldo')), findsOneWidget);
    expect(find.text('Rp 100'), findsWidgets);

    await tester.tap(find.byKey(const Key('tambah_transaksi')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(keteranganFieldKey), 'Beli ATK');
    await tester.enterText(find.byKey(nominalFieldKey), '40');
    await tester.tap(find.byKey(jenisFieldKey));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pengeluaran').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(tombolSimpanKey));
    await tester.pumpAndSettle();

    expect(find.text('Rp 60'), findsWidgets);
    expect(find.text('Iuran kas'), findsOneWidget);
    expect(find.text('Beli ATK'), findsOneWidget);
  });
}
