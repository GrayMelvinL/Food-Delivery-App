import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../models/restaurant.dart';
import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';
import '../widgets/food_vertical_list.dart';
import '../widgets/section_title.dart';

class RestaurantDetailPage extends StatefulWidget {
  final Restaurant restaurant;
  final void Function(Food food) onFoodTap;
  final bool Function(String foodId) isFavoriteFood;
  final void Function(Food food) onFavoriteTap;
  final double Function(Food food) getAverageRating;

  const RestaurantDetailPage({
    super.key,
    required this.restaurant,
    required this.onFoodTap,
    required this.isFavoriteFood,
    required this.onFavoriteTap,
    required this.getAverageRating,
  });

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  @override
  Widget build(BuildContext context) {
    final restaurantFoods = foods
        .where((food) => food.restaurantId == widget.restaurant.id)
        .toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.network(
                    widget.restaurant.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: kOrange),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.restaurant.name,
                      style: const TextStyle(
                        color: kOrange,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.restaurant.description,
                      style: const TextStyle(color: Colors.black54, height: 1.5),
                    ),
                    const SizedBox(height: 14),
                    infoRow(Icons.location_on, widget.restaurant.address),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        infoChip(Icons.star, '${widget.restaurant.rating}'),
                        const SizedBox(width: 10),
                        infoChip(Icons.timer, '${widget.restaurant.deliveryMinutes} min'),
                        const SizedBox(width: 10),
                        infoChip(Icons.delivery_dining, rupiah(widget.restaurant.deliveryFee)),
                      ],
                    ),
                  ],
                ),
              ),
              const SectionTitle(title: 'Menu Restoran'),
              FoodVerticalList(
                foodList: restaurantFoods,
                onTap: widget.onFoodTap,
                isFavoriteFood: widget.isFavoriteFood,
                onFavoriteTap: (food) {
                  widget.onFavoriteTap(food);
                  setState(() {});
                },
                getAverageRating: widget.getAverageRating,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: kOrange, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.black54),
          ),
        ),
      ],
    );
  }

  Widget infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: kOrangeLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: kOrange, size: 17),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(color: kOrange, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
