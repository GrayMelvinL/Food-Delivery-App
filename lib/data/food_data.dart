import 'package:flutter/material.dart';

import '../models/food.dart';
import '../models/food_category.dart';

const List<FoodCategory> categories = [
  FoodCategory(name: 'Burger', icon: Icons.lunch_dining),
  FoodCategory(name: 'Pizza', icon: Icons.local_pizza),
  FoodCategory(name: 'Fries', icon: Icons.fastfood),
  FoodCategory(name: 'Chicken', icon: Icons.set_meal),
  FoodCategory(name: 'Drink', icon: Icons.local_drink),
];

const List<Food> foods = [
  Food(
    id: 'f1',
    restaurantId: 'r1',
    restaurantName: 'Burger House',
    name: 'Cheese Burger',
    category: 'Burger',
    image:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=80',
    description:
        'Burger lembut dengan daging juicy, keju leleh, sayuran segar, dan saus spesial. Cocok untuk menu makan siang cepat.',
    price: 35000,
    rating: 4.7,
    preparationMinutes: 15,
    isNew: true,
    isPopular: true,
  ),
  Food(
    id: 'f2',
    restaurantId: 'r2',
    restaurantName: 'Pizza Corner',
    name: 'Pepperoni Pizza',
    category: 'Pizza',
    image:
        'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?auto=format&fit=crop&w=900&q=80',
    description:
        'Pizza renyah dengan topping pepperoni, mozzarella, saus tomat, dan taburan oregano.',
    price: 68000,
    rating: 4.8,
    preparationMinutes: 22,
    isNew: true,
    isPopular: true,
  ),
  Food(
    id: 'f3',
    restaurantId: 'r1',
    restaurantName: 'Burger House',
    name: 'Crispy French Fries',
    category: 'Fries',
    image:
        'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?auto=format&fit=crop&w=900&q=80',
    description:
        'Kentang goreng renyah dengan bumbu gurih. Pas untuk camilan atau pendamping burger.',
    price: 22000,
    rating: 4.4,
    preparationMinutes: 10,
    isNew: true,
  ),
  Food(
    id: 'f4',
    restaurantId: 'r3',
    restaurantName: 'Crispy Chicken Lab',
    name: 'Fried Chicken Bowl',
    category: 'Chicken',
    image:
        'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=900&q=80',
    description:
        'Ayam goreng crispy dengan nasi hangat, sayuran, dan saus pilihan.',
    price: 42000,
    rating: 4.6,
    preparationMinutes: 16,
    isPopular: true,
  ),
  Food(
    id: 'f5',
    restaurantId: 'r1',
    restaurantName: 'Burger House',
    name: 'Chicken Sandwich',
    category: 'Burger',
    image:
        'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=80',
    description:
        'Sandwich ayam panggang dengan roti lembut, selada, tomat, dan saus mayo.',
    price: 32000,
    rating: 4.5,
    preparationMinutes: 12,
  ),
  Food(
    id: 'f6',
    restaurantId: 'r4',
    restaurantName: 'Fresh Drink Station',
    name: 'Orange Fresh Drink',
    category: 'Drink',
    image:
        'https://images.unsplash.com/photo-1613478223719-2ab802602423?auto=format&fit=crop&w=900&q=80',
    description: 'Minuman jeruk segar dingin untuk melengkapi pesanan makanan.',
    price: 18000,
    rating: 4.3,
    preparationMinutes: 8,
  ),
  Food(
    id: 'f7',
    restaurantId: 'r3',
    restaurantName: 'Crispy Chicken Lab',
    name: 'Spicy Chicken Wings',
    category: 'Chicken',
    image:
        'https://images.unsplash.com/photo-1527477396000-e27163b481c2?auto=format&fit=crop&w=900&q=80',
    description:
        'Sayap ayam pedas dengan tekstur crispy dan saus cabai manis gurih.',
    price: 38000,
    rating: 4.7,
    preparationMinutes: 17,
    isPopular: true,
  ),
  Food(
    id: 'f8',
    restaurantId: 'r4',
    restaurantName: 'Fresh Drink Station',
    name: 'Chocolate Milkshake',
    category: 'Drink',
    image:
        'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=900&q=80',
    description:
        'Milkshake cokelat dingin dengan rasa manis creamy dan topping sederhana.',
    price: 24000,
    rating: 4.5,
    preparationMinutes: 7,
    isNew: true,
  ),
];
