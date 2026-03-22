import 'cart_item.dart';

enum OrderStatus { processing, shipped, delivered, cancelled }

class Order {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double tax;
  final double total;
  final DateTime date;
  OrderStatus status;
  final String deliveryAddress;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    this.shipping = 0,
    required this.tax,
    required this.total,
    required this.date,
    this.status = OrderStatus.processing,
    required this.deliveryAddress,
  });

  String get statusLabel {
    switch (status) {
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'In Transit';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get formattedDate {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
