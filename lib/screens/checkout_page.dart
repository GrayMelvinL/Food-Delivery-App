import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/user_profile.dart';
import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartItem> cart;
  final UserProfile profile;
  final int itemsTotal;
  final int deliveryFee;
  final int total;
  final void Function({
    required String name,
    required String phone,
    required String address,
    required String paymentMethod,
    required String note,
  }) onPlaceOrder;

  const CheckoutPage({
    super.key,
    required this.cart,
    required this.profile,
    required this.itemsTotal,
    required this.deliveryFee,
    required this.total,
    required this.onPlaceOrder,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  late final TextEditingController nameController;
  late final TextEditingController phoneController;
  late final TextEditingController addressController;
  final noteController = TextEditingController();
  String paymentMethod = 'Cash On Delivery';

  final List<String> paymentMethods = const [
    'Cash On Delivery',
    'Transfer Bank',
    'E-Wallet',
  ];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.profile.name);
    phoneController = TextEditingController(text: widget.profile.phone);
    addressController = TextEditingController(text: widget.profile.address);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            title('Delivery Detail'),
            const SizedBox(height: 12),
            inputField('Nama Penerima', Icons.person, nameController),
            const SizedBox(height: 12),
            inputField('Nomor Telepon', Icons.phone, phoneController,
                keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            inputField(
              'Alamat Pengiriman',
              Icons.location_on,
              addressController,
              maxLines: 3,
            ),
            const SizedBox(height: 22),
            title('Payment Method'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: paymentMethod,
                  isExpanded: true,
                  items: paymentMethods
                      .map(
                        (method) => DropdownMenuItem<String>(
                          value: method,
                          child: Text(method),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => paymentMethod = value);
                  },
                ),
              ),
            ),
            const SizedBox(height: 22),
            title('Catatan Pesanan'),
            const SizedBox(height: 10),
            inputField(
              'Contoh: jangan terlalu pedas',
              Icons.edit_note,
              noteController,
              maxLines: 2,
            ),
            const SizedBox(height: 22),
            title('Order Summary'),
            const SizedBox(height: 10),
            orderSummaryCard(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                onPressed: confirmOrder,
                child: const Text(
                  'Place Order',
                  style: TextStyle(color: Colors.white, fontSize: 21),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget title(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: kTextDark,
      ),
    );
  }

  Widget inputField(
    String label,
    IconData icon,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: kOrange),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget orderSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ...widget.cart.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text('${item.quantity}x ${item.food.name}'),
                  ),
                  Text(rupiah(item.subtotal)),
                ],
              ),
            ),
          ),
          const Divider(height: 22),
          summaryRow('Subtotal', rupiah(widget.itemsTotal)),
          const SizedBox(height: 6),
          summaryRow('Ongkir', rupiah(widget.deliveryFee)),
          const SizedBox(height: 6),
          summaryRow('Total', rupiah(widget.total), large: true),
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
            fontWeight: large ? FontWeight.bold : FontWeight.w500,
            fontSize: large ? 21 : 15,
          ),
        ),
      ],
    );
  }

  void confirmOrder() {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama, telepon, dan alamat wajib diisi.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    widget.onPlaceOrder(
      name: nameController.text,
      phone: phoneController.text,
      address: addressController.text,
      paymentMethod: paymentMethod,
      note: noteController.text,
    );

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Order Berhasil'),
          content: const Text('Pesanan berhasil dibuat dan masuk ke Order History.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
