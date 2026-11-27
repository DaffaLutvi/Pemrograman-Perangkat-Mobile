import 'package:material_ui/material_ui.dart';

import '../../../domain/models/menu_item.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({
    super.key,
    required this.items,
    required this.selectedMenuId,
    required this.quantityFor,
    required this.onSelect,
    required this.onAdd,
  });

  final List<MenuItem> items;
  final String? selectedMenuId;
  final int Function(MenuItem item) quantityFor;
  final ValueChanged<MenuItem> onSelect;
  final ValueChanged<MenuItem> onAdd;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('Menu tidak ditemukan.'));
    }

    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return CustomScrollView(
      slivers: [
        SliverGrid(
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 320,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 280 * textScale.clamp(1, 2),
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            final item = items[index];
            final isSelected = item.id == selectedMenuId;
            return Card(
              clipBehavior: Clip.antiAlias,
              color: isSelected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              child: InkWell(
                onTap: () => onSelect(item),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            item.kategori == 'Minuman'
                                ? Icons.local_cafe_outlined
                                : Icons.lunch_dining_outlined,
                          ),
                          const Spacer(),
                          if (quantityFor(item) > 0)
                            Text('${quantityFor(item)}×'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.nama,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.deskripsi,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Rp ${item.harga}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton.filledTonal(
                            tooltip: 'Tambah ${item.nama}',
                            onPressed: () => onAdd(item),
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }, childCount: items.length),
        ),
      ],
    );
  }
}
