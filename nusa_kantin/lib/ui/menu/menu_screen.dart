import 'package:material_ui/material_ui.dart';

import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSizeBreakpoints.fromWidth(
      MediaQuery.sizeOf(context).width,
    );
    final isCompact = windowSize == WindowSize.compact;
    final selectedMenu = viewModel.selectedMenu;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Kantin kampus', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 4),
        Text(
          'Mau makan apa hari ini?',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in viewModel.categories)
              FilterChip(
                label: Text(category),
                selected: category == viewModel.selectedCategory,
                onSelected: (_) => viewModel.selectCategory(category),
              ),
          ],
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.all(20),
      child: isCompact
          ? CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: header),
                SliverPadding(
                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                  sliver: MenuList(
                    items: viewModel.visibleMenuItems,
                    selectedMenuId: selectedMenu?.id,
                    quantityFor: viewModel.quantityFor,
                    onSelect: viewModel.selectMenu,
                    onAdd: viewModel.addItem,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                header,
                const SizedBox(height: 12),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 3,
                        child: MenuGrid(
                          items: viewModel.visibleMenuItems,
                          selectedMenuId: viewModel.selectedMenu?.id,
                          quantityFor: viewModel.quantityFor,
                          onSelect: viewModel.selectMenu,
                          onAdd: viewModel.addItem,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: MenuDetail(
                          item: selectedMenu,
                          quantity: selectedMenu == null
                              ? 0
                              : viewModel.quantityFor(selectedMenu),
                          onAdd: selectedMenu == null
                              ? null
                              : () => viewModel.addItem(selectedMenu),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
