import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../utils/app_colors.dart';

class RecentlyAddedRow extends StatelessWidget {
  final void Function(String category) onCategoryTap;

  const RecentlyAddedRow({
    super.key,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.take(4).map((category) {
          return GestureDetector(
            onTap: () => onCategoryTap(category.name),
            child: CircleAvatar(
              radius: 35,
              backgroundColor: kOrangeLight,
              child: Icon(category.icon, color: kOrange, size: 34),
            ),
          );
        }).toList(),
      ),
    );
  }
}
