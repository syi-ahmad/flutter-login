import 'package:flutter/foundation.dart';

class CartProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  void addToCart(Map<String, dynamic> product) {
    for (var item in _items) {
      if (item['nama'] == product['nama']) {
        item['jumlah'] = item['jumlah'] + 1;
        notifyListeners();
        return;
      }
    }

    _items.add({
      ...product,
      'jumlah': 1,
    });

    notifyListeners();
  }

  double get totalPrice {
    double total = 0;

    for (var item in _items) {
      total += item['harga'] * item['jumlah'];
    }

    return total;
  }
}