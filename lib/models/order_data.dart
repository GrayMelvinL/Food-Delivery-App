import 'cart_item.dart';

class OrderData {
  final String id;
  final String customerName;
  final String phone;
  final String address;
  final String paymentMethod;
  final String note;
  final DateTime date;
  final List<CartItem> items;
  final int deliveryFee;
  final String status;

  const OrderData({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.paymentMethod,
    required this.note,
    required this.date,
    required this.items,
    required this.deliveryFee,
    this.status = 'Pesanan diproses',
  });

  int get itemsTotal => items.fold(0, (total, item) => total + item.subtotal);

  int get total => itemsTotal + deliveryFee;
}
