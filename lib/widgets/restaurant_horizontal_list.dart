import 'package:flutter/material.dart';

import '../models/restaurant.dart';
import 'restaurant_card.dart';

class RestaurantHorizontalList extends StatelessWidget {
  final List<Restaurant> restaurants;
  final void Function(Restaurant restaurant) onTap;

  const RestaurantHorizontalList({
    super.key,
    required this.restaurants,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];
          return RestaurantCard(
            restaurant: restaurant,
            horizontal: true,
            onTap: () => onTap(restaurant),
          );
        },
      ),
    );
  }
}
