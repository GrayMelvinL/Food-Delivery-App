import 'package:flutter/material.dart';

import '../data/restaurant_data.dart';
import '../models/restaurant.dart';
import '../widgets/restaurant_card.dart';

class RestaurantListPage extends StatelessWidget {
  final void Function(Restaurant restaurant) onRestaurantTap;

  const RestaurantListPage({
    super.key,
    required this.onRestaurantTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Restoran')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];
          return RestaurantCard(
            restaurant: restaurant,
            onTap: () => onRestaurantTap(restaurant),
          );
        },
      ),
    );
  }
}
