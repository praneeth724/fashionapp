import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/order.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  final List<Order> _orders = [];

  Map<String, CartItem> get items => {..._items};
  List<Order> get orders => [..._orders];

  int get itemCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get tax => subtotal * 0.08;

  double get shipping => subtotal > 500 ? 0 : 25;

  double get total => subtotal + tax + shipping;

  bool contains(String productId) => _items.containsKey(productId);

  void addItem(Product product, String size, {String color = ''}) {
    final key = '${product.id}_$size';
    if (_items.containsKey(key)) {
      _items[key] = _items[key]!.copyWith(quantity: _items[key]!.quantity + 1);
    } else {
      _items[key] = CartItem(
        id: key,
        product: product,
        quantity: 1,
        selectedSize: size,
        selectedColor: color,
      );
    }
    notifyListeners();
  }

  void removeItem(String cartItemId) {
    _items.remove(cartItemId);
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int quantity) {
    if (!_items.containsKey(cartItemId)) return;
    if (quantity <= 0) {
      removeItem(cartItemId);
      return;
    }
    _items[cartItemId] = _items[cartItemId]!.copyWith(quantity: quantity);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  Order placeOrder(String address) {
    final order = Order(
      id: 'AT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: _items.values.toList(),
      subtotal: subtotal,
      shipping: shipping,
      tax: tax,
      total: total,
      date: DateTime.now(),
      deliveryAddress: address,
    );
    _orders.insert(0, order);
    clear();
    return order;
  }
}
