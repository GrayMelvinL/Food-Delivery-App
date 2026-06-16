import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../widgets/food_vertical_list.dart';

class CategoryPage extends StatefulWidget {
  final String category;
  final void Function(Food food) onFoodTap;
  final bool Function(String foodId) isFavoriteFood;
  final void Function(Food food) onFavoriteTap;
  final double Function(Food food) getAverageRating;

  const CategoryPage({
    super.key,
    required this.category,
    required this.onFoodTap,
    required this.isFavoriteFood,
    required this.onFavoriteTap,
    required this.getAverageRating,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    final categoryFoods = foods
        .where((food) => food.category == widget.category)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: categoryFoods.isEmpty
          ? const Center(child: Text('Belum ada makanan pada kategori ini'))
          : SingleChildScrollView(
              child: FoodVerticalList(
                foodList: categoryFoods,
                onTap: widget.onFoodTap,
                isFavoriteFood: widget.isFavoriteFood,
                onFavoriteTap: (food) {
                  widget.onFavoriteTap(food);
                  setState(() {});
                },
                getAverageRating: widget.getAverageRating,
              ),
            ),
    );
  }
}
