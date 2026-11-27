import 'package:material_ui/material_ui.dart';

import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key});

  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  final MenuViewModel _viewModel = MenuViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF167D62),
          surface: const Color(0xFFF7F8F5),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
      ),
      home: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) => _NusaKantinShell(viewModel: _viewModel),
      ),
    );
  }
}

class _NusaKantinShell extends StatefulWidget {
  const _NusaKantinShell({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  State<_NusaKantinShell> createState() => _NusaKantinShellState();
}

class _NusaKantinShellState extends State<_NusaKantinShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSizeBreakpoints.fromWidth(
      MediaQuery.sizeOf(context).width,
    );
    final isCompact = windowSize == WindowSize.compact;
    final screens = [
      MenuScreen(viewModel: widget.viewModel),
      PesananScreen(viewModel: widget.viewModel),
    ];

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (!isCompact)
              NavigationRail(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() => _selectedIndex = index);
                },
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.restaurant_menu_outlined),
                    selectedIcon: Icon(Icons.restaurant_menu),
                    label: Text('Menu'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.receipt_long_outlined),
                    selectedIcon: Icon(Icons.receipt_long),
                    label: Text('Pesanan'),
                  ),
                ],
              ),
            Expanded(
              child: IndexedStack(index: _selectedIndex, children: screens),
            ),
          ],
        ),
      ),
      bottomNavigationBar: isCompact
          ? NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.restaurant_menu_outlined),
                  selectedIcon: Icon(Icons.restaurant_menu),
                  label: 'Menu',
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt_long_outlined),
                  selectedIcon: Icon(Icons.receipt_long),
                  label: 'Pesanan',
                ),
              ],
            )
          : null,
    );
  }
}
