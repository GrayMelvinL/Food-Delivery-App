import 'package:flutter/material.dart';

import '../data/restaurant_data.dart';
import '../models/cart_item.dart';
import '../models/food.dart';
import '../models/user_profile.dart';
import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cart;
  final UserProfile profile;
  final void Function(Food food, int delta) onChangeQuantity;
  final void Function(Food food) onRemove;
  final void Function({
    required String name,
    required String phone,
    required String address,
    required String paymentMethod,
    required String note,
  }) onPlaceOrder;

  const CartPage({
    super.key,
    required this.cart,
    required this.profile,
    required this.onChangeQuantity,
    required this.onRemove,
    required this.onPlaceOrder,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int get itemsTotal => widget.cart.fold(0, (sum, item) => sum + item.subtotal);

  int get deliveryFee {
    final restaurantIds = widget.cart.map((item) => item.food.restaurantId).toSet();
    int total = 0;

    for (final id in restaurantIds) {
      total += findRestaurantById(id).deliveryFee;
    }

    return total;
  }

  int get total => itemsTotal + deliveryFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja')),
      body: widget.cart.isEmpty
          ? const Center(
              child: Text(
                'Keranjang masih kosong.\nTambahkan makanan terlebih dahulu.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45, fontSize: 16),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      final item = widget.cart[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                item.food.image,
                                width: 75,
                                height: 75,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.food.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    item.food.restaurantName,
                                    style: const TextStyle(
                                      color: Colors.black38,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    rupiah(item.food.price),
                                    style: const TextStyle(color: kOrange),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          widget.onChangeQuantity(item.food, -1);
                                          setState(() {});
                                        },
                                        icon: const Icon(Icons.remove_circle_outline),
                                      ),
                                      Text('${item.quantity}'),
                                      IconButton(
                                        onPressed: () {
                                          widget.onChangeQuantity(item.food, 1);
                                          setState(() {});
                                        },
                                        icon: const Icon(Icons.add_circle_outline),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    widget.onRemove(item.food);
                                    setState(() {});
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                                Text(
                                  rupiah(item.subtotal),
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      summaryRow('Subtotal', rupiah(itemsTotal)),
                      const SizedBox(height: 6),
                      summaryRow('Ongkir', rupiah(deliveryFee)),
                      const Divider(height: 22),
                      summaryRow(
                        'Total Bill',
                        rupiah(total),
                        large: true,
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kOrange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          onPressed: openCheckout,
                          child: const Text(
                            'Checkout',
                            style: TextStyle(color: Colors.white, fontSize: 22),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget summaryRow(String label, String value, {bool large = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: large ? 18 : 15)),
        Text(
          value,
          style: TextStyle(
            color: large ? kOrange : kTextDark,
            fontSize: large ? 22 : 15,
            fontWeight: large ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void openCheckout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          cart: widget.cart,
          profile: widget.profile,
          itemsTotal: itemsTotal,
          deliveryFee: deliveryFee,
          total: total,
          onPlaceOrder: widget.onPlaceOrder,
        ),
      ),
    );
  }
}
