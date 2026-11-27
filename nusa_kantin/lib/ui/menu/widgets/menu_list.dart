import 'package:material_ui/material_ui.dart';

import '../../../domain/models/menu_item.dart';

class MenuList extends StatelessWidget {
  const MenuList({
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
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: Text('Menu tidak ditemukan.')),
      );
    }

    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = item.id == selectedMenuId;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          clipBehavior: Clip.antiAlias,
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : null,
          child: InkWell(
            onTap: () => onSelect(item),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .primaryContainer,
                    child: Icon(
                      item.kategori == 'Minuman'
                          ? Icons.local_cafe_outlined
                          : Icons.lunch_dining_outlined,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 3),
                        Text(item.deskripsi),
                        const SizedBox(height: 5),
                        Text(
                          _formatRupiah(item.harga),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (quantityFor(item) > 0)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Text('${quantityFor(item)}×'),
                    ),
                  IconButton.filledTonal(
                    tooltip: 'Tambah ${item.nama}',
                    onPressed: () => onAdd(item),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatRupiah(int amount) => 'Rp ${amount.toString()}';
}
