import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../utils/app_colors.dart';
import '../widgets/food_vertical_list.dart';

class FavoritePage extends StatefulWidget {
  final Set<String> favoriteFoodIds;
  final void Function(Food food) onFoodTap;
  final void Function(Food food) onFavoriteTap;
  final bool Function(String foodId) isFavoriteFood;
  final double Function(Food food) getAverageRating;

  const FavoritePage({
    super.key,
    required this.favoriteFoodIds,
    required this.onFoodTap,
    required this.onFavoriteTap,
    required this.isFavoriteFood,
    required this.getAverageRating,
  });

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    final favoriteFoods = foods
        .where((food) => widget.favoriteFoodIds.contains(food.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: favoriteFoods.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, color: kOrange, size: 70),
                    SizedBox(height: 14),
                    Text(
                      'Belum ada makanan favorit.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kTextDark,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Tekan ikon hati pada makanan untuk menyimpannya di halaman ini.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black45),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: FoodVerticalList(
                  foodList: favoriteFoods,
                  onTap: widget.onFoodTap,
                  isFavoriteFood: widget.isFavoriteFood,
                  onFavoriteTap: (food) {
                    widget.onFavoriteTap(food);
                    setState(() {});
                  },
                  getAverageRating: widget.getAverageRating,
                ),
              ),
            ),
    );
  }
}
