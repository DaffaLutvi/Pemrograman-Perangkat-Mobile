import 'package:material_ui/material_ui.dart';

import '../../../domain/models/menu_item.dart';

class MenuDetail extends StatelessWidget {
  const MenuDetail({
    super.key,
    required this.item,
    required this.quantity,
    required this.onAdd,
  });

  final MenuItem? item;
  final int quantity;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final iconSize = constraints.maxWidth < 300 ? 48.0 : 72.0;
        return Card(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: item == null
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.touch_app_outlined, size: iconSize),
                      const SizedBox(height: 12),
                      Text(
                        'Pilih menu untuk melihat detailnya.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: iconSize,
                          child: Icon(
                            item!.kategori == 'Minuman'
                                ? Icons.local_cafe_outlined
                                : Icons.lunch_dining_outlined,
                            size: iconSize,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Chip(label: Text(item!.kategori)),
                      const SizedBox(height: 8),
                      Text(
                        item!.nama,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(item!.deskripsi),
                      const SizedBox(height: 16),
                      Text(
                        'Rp ${item!.harga}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (quantity > 0) ...[
                        const SizedBox(height: 8),
                        Text('Di pesanan: $quantity'),
                      ],
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: onAdd,
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah ke pesanan'),
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
