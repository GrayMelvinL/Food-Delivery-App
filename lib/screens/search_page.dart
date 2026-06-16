import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../utils/app_colors.dart';
import '../widgets/food_vertical_list.dart';

class SearchPage extends StatefulWidget {
  final void Function(Food food) onFoodTap;
  final bool Function(String foodId) isFavoriteFood;
  final void Function(Food food) onFavoriteTap;
  final double Function(Food food) getAverageRating;

  const SearchPage({
    super.key,
    required this.onFoodTap,
    required this.isFavoriteFood,
    required this.onFavoriteTap,
    required this.getAverageRating,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final controller = TextEditingController();
  String keyword = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = foods.where((food) {
      final key = keyword.toLowerCase();
      return food.name.toLowerCase().contains(key) ||
          food.category.toLowerCase().contains(key) ||
          food.restaurantName.toLowerCase().contains(key);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              autofocus: true,
              onChanged: (value) => setState(() => keyword = value),
              decoration: InputDecoration(
                hintText: 'Search food, category, or restaurant',
                prefixIcon: const Icon(Icons.search, color: kOrange),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: FoodVerticalList(
              foodList: results,
              onTap: widget.onFoodTap,
              shrinkWrap: false,
              physics: const AlwaysScrollableScrollPhysics(),
              isFavoriteFood: widget.isFavoriteFood,
              onFavoriteTap: (food) {
                widget.onFavoriteTap(food);
                setState(() {});
              },
              getAverageRating: widget.getAverageRating,
            ),
          ),
        ],
      ),
    );
  }
}
