import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';
import 'package:nusa_kantin/ui/menu/menu_view_model.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';

void main() {
  group('Window size breakpoints', () {
    test('classifies compact, medium, and expanded widths', () {
      expect(WindowSizeBreakpoints.fromWidth(599), WindowSize.compact);
      expect(WindowSizeBreakpoints.fromWidth(600), WindowSize.medium);
      expect(WindowSizeBreakpoints.fromWidth(839), WindowSize.medium);
      expect(WindowSizeBreakpoints.fromWidth(840), WindowSize.expanded);
    });
  });

  test('view model tracks order quantities and totals', () {
    final viewModel = MenuViewModel();
    final nasiGoreng = viewModel.menuItems.first;

    viewModel.addItem(nasiGoreng);
    viewModel.addItem(nasiGoreng);

    expect(viewModel.totalItems, 2);
    expect(viewModel.totalPrice, 36000);

    viewModel.removeItem(nasiGoreng);
    expect(viewModel.totalItems, 1);
    expect(viewModel.totalPrice, 18000);
    viewModel.dispose();
  });

  testWidgets('menu remains usable at 200% text scale on a compact screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(find.text('Mau makan apa hari ini?'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet shows the grid, detail panel, and navigation rail', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(SliverGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'orders remain scrollable in phone landscape at 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(568, 320);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(const NusaKantinApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Pesanan').first);
      await tester.pumpAndSettle();
      expect(find.text('Pesanan saya'), findsOneWidget);
      expect(find.text('Pesanan masih kosong.'), findsOneWidget);
      await tester.drag(
        find.byType(CustomScrollView).last,
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();
      expect(find.text('Total: Rp 0'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
