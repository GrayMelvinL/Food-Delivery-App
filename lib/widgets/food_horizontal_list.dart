import 'package:flutter/material.dart';

import '../models/food.dart';
import 'food_card.dart';

class FoodHorizontalList extends StatelessWidget {
  final List<Food> foodList;
  final void Function(Food food) onTap;
  final bool Function(String foodId)? isFavoriteFood;
  final void Function(Food food)? onFavoriteTap;
  final double Function(Food food)? getAverageRating;

  const FoodHorizontalList({
    super.key,
    required this.foodList,
    required this.onTap,
    this.isFavoriteFood,
    this.onFavoriteTap,
    this.getAverageRating,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: foodList.length,
        itemBuilder: (context, index) {
          final food = foodList[index];

          return FoodCard(
            food: food,
            onTap: () => onTap(food),
            isFavorite: isFavoriteFood?.call(food.id) ?? false,
            onFavoriteTap: onFavoriteTap == null ? null : () => onFavoriteTap!(food),
            displayRating: getAverageRating?.call(food),
          );
        },
      ),
    );
  }
}
