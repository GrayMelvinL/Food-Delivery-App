import 'package:flutter/material.dart';

import '../models/food.dart';
import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';

class FoodVerticalList extends StatelessWidget {
  final List<Food> foodList;
  final void Function(Food food) onTap;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final bool Function(String foodId)? isFavoriteFood;
  final void Function(Food food)? onFavoriteTap;
  final double Function(Food food)? getAverageRating;

  const FoodVerticalList({
    super.key,
    required this.foodList,
    required this.onTap,
    this.shrinkWrap = true,
    this.physics = const NeverScrollableScrollPhysics(),
    this.isFavoriteFood,
    this.onFavoriteTap,
    this.getAverageRating,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      itemCount: foodList.length,
      itemBuilder: (context, index) {
        final food = foodList[index];
        final rating = getAverageRating?.call(food) ?? food.rating;
        final isFavorite = isFavoriteFood?.call(food.id) ?? false;

        return GestureDetector(
          onTap: () => onTap(food),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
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
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        food.image,
                        width: 84,
                        height: 84,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (onFavoriteTap != null)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: GestureDetector(
                          onTap: () => onFavoriteTap!(food),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.white,
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.red : kOrange,
                              size: 17,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${food.restaurantName} • ${food.category}',
                        style: const TextStyle(color: Colors.black45),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          Text('$rating'),
                          const SizedBox(width: 8),
                          const Icon(Icons.timer, color: kOrange, size: 17),
                          Text(' ${food.preparationMinutes} min'),
                          const Spacer(),
                          Text(
                            rupiah(food.price),
                            style: const TextStyle(
                              color: kOrange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
