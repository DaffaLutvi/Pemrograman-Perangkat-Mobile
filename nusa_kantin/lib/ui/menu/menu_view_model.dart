import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  MenuViewModel({MenuRepository repository = const MenuRepository()})
    : _menuItems = repository.getMenu();

  final List<MenuItem> _menuItems;
  final Map<String, int> _quantities = {};
  String _selectedCategory = 'Semua';
  String? _selectedMenuId;

  List<MenuItem> get menuItems => List.unmodifiable(_menuItems);
  List<String> get categories => [
    'Semua',
    ...{for (final item in _menuItems) item.kategori},
  ];
  String get selectedCategory => _selectedCategory;
  MenuItem? get selectedMenu => _menuById(_selectedMenuId);
  Map<String, int> get quantities => Map.unmodifiable(_quantities);

  List<MenuItem> get visibleMenuItems => _selectedCategory == 'Semua'
      ? menuItems
      : _menuItems
            .where((item) => item.kategori == _selectedCategory)
            .toList(growable: false);

  List<MenuItem> get orderedItems => _menuItems
      .where((item) => (_quantities[item.id] ?? 0) > 0)
      .toList(growable: false);

  int quantityFor(MenuItem item) => _quantities[item.id] ?? 0;

  int get totalItems =>
      _quantities.values.fold(0, (total, quantity) => total + quantity);

  int get totalPrice => orderedItems.fold(
    0,
    (total, item) => total + item.harga * quantityFor(item),
  );

  void selectCategory(String category) {
    if (!categories.contains(category) || category == _selectedCategory) return;
    _selectedCategory = category;
    if (!visibleMenuItems.any((item) => item.id == _selectedMenuId)) {
      _selectedMenuId = null;
    }
    notifyListeners();
  }

  void selectMenu(MenuItem item) {
    _selectedMenuId = item.id;
    notifyListeners();
  }

  void addItem(MenuItem item) {
    _quantities.update(item.id, (quantity) => quantity + 1, ifAbsent: () => 1);
    _selectedMenuId = item.id;
    notifyListeners();
  }

  void removeItem(MenuItem item) {
    final quantity = quantityFor(item);
    if (quantity == 0) return;
    if (quantity == 1) {
      _quantities.remove(item.id);
    } else {
      _quantities[item.id] = quantity - 1;
    }
    notifyListeners();
  }

  void clearOrder() {
    if (_quantities.isEmpty) return;
    _quantities.clear();
    notifyListeners();
  }

  MenuItem? _menuById(String? id) {
    if (id == null) return null;
    for (final item in _menuItems) {
      if (item.id == id) return item;
    }
    return null;
  }
}
