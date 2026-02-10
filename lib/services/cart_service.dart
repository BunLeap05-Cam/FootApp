import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class CartService {
  final ValueNotifier<List<Product>> items = ValueNotifier<List<Product>>([]);

  void add(Product p) {
    final list = List<Product>.from(items.value);
    list.add(p);
    items.value = list;
  }

  void remove(Product p) {
    final list = List<Product>.from(items.value);
    list.remove(p);
    items.value = list;
  }

  void clear() {
    items.value = [];
  }

  double get total => items.value.fold(0.0, (s, p) => s + p.price);
}

final cartService = CartService();
