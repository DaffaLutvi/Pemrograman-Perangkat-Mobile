import 'package:material_ui/material_ui.dart';

import '../../domain/models/menu_item.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final menuItems = viewModel.orderedItems;
          final list = _OrderList(items: menuItems, viewModel: viewModel);
          final summary = _OrderSummary(viewModel: viewModel);

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: list),
                const SizedBox(width: 20),
                SizedBox(
                  width: 280,
                  child: SingleChildScrollView(child: summary),
                ),
              ],
            );
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _OrderHeading()),
              if (menuItems.isEmpty)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: _EmptyOrderMessage(),
                  ),
                )
              else
                SliverList.builder(
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return _OrderItemTile(
                      item: item,
                      quantity: viewModel.quantityFor(item),
                      onAdd: () => viewModel.addItem(item),
                      onRemove: () => viewModel.removeItem(item),
                    );
                  },
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                  child: summary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  const _OrderList({required this.items, required this.viewModel});

  final List<MenuItem> items;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _OrderHeading()),
        if (items.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyOrderMessage(),
          )
        else
          SliverList.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _OrderItemTile(
                item: item,
                quantity: viewModel.quantityFor(item),
                onAdd: () => viewModel.addItem(item),
                onRemove: () => viewModel.removeItem(item),
              );
            },
          ),
      ],
    );
  }
}

class _OrderHeading extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        'Pesanan saya',
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _EmptyOrderMessage extends StatelessWidget {
  const _EmptyOrderMessage();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long_outlined, size: 44),
          SizedBox(height: 8),
          Text('Pesanan masih kosong.'),
          Text('Yuk, pilih menu favoritmu!'),
        ],
      ),
    );
  }
}

class _OrderItemTile extends StatelessWidget {
  const _OrderItemTile({
    required this.item,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  final MenuItem item;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.nama,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text('Rp ${item.harga} per item'),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Kurangi ${item.nama}',
              onPressed: onRemove,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$quantity'),
            IconButton(
              tooltip: 'Tambah ${item.nama}',
              onPressed: onAdd,
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Ringkasan', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('Jumlah item: ${viewModel.totalItems}'),
            const SizedBox(height: 4),
            Text(
              'Total: Rp ${viewModel.totalPrice}',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (viewModel.totalItems > 0) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: viewModel.clearOrder,
                child: const Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    Icon(Icons.delete_outline),
                    Text('Kosongkan pesanan', textAlign: TextAlign.center),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
