import 'package:flutter/material.dart';

import '../data/restaurant_data.dart';
import '../models/cart_item.dart';
import '../models/food.dart';
import '../models/order_data.dart';
import '../models/review.dart';
import '../models/user_profile.dart';
import '../screens/home_page.dart';
import '../screens/login_page.dart';
import '../utils/app_colors.dart';

class FoodDeliveryApp extends StatefulWidget {
  const FoodDeliveryApp({super.key});

  @override
  State<FoodDeliveryApp> createState() => _FoodDeliveryAppState();
}

class _FoodDeliveryAppState extends State<FoodDeliveryApp> {
  bool isLoggedIn = false;

  UserProfile profile = const UserProfile(
    name: 'Guest User',
    email: 'user@email.com',
    phone: '081234567890',
    address: 'Jl. Contoh No. 10, Balikpapan',
  );

  final List<CartItem> cart = [];
  final List<OrderData> orders = [];
  final Set<String> favoriteFoodIds = {};
  final Map<String, List<Review>> reviewsByFoodId = {};

  int get cartCount => cart.fold(0, (total, item) => total + item.quantity);

  void login({required String name, required String email}) {
    setState(() {
      profile = profile.copyWith(
        name: name.trim().isEmpty ? 'Guest User' : name.trim(),
        email: email.trim().isEmpty ? 'user@email.com' : email.trim(),
      );
      isLoggedIn = true;
    });
  }

  void logout() {
    setState(() {
      isLoggedIn = false;
    });
  }

  void updateProfile(UserProfile updatedProfile) {
    setState(() {
      profile = updatedProfile;
    });
  }

  void toggleFavorite(Food food) {
    setState(() {
      if (favoriteFoodIds.contains(food.id)) {
        favoriteFoodIds.remove(food.id);
      } else {
        favoriteFoodIds.add(food.id);
      }
    });
  }

  bool isFavoriteFood(String foodId) {
    return favoriteFoodIds.contains(foodId);
  }

  List<Review> getReviews(String foodId) {
    return List<Review>.unmodifiable(reviewsByFoodId[foodId] ?? const <Review>[]);
  }

  double getAverageRating(Food food) {
    final reviews = reviewsByFoodId[food.id] ?? const <Review>[];
    if (reviews.isEmpty) return food.rating;

    final totalRating = reviews.fold<int>(0, (total, review) => total + review.rating);
    final averageFromReviews = totalRating / reviews.length;
    return double.parse(averageFromReviews.toStringAsFixed(1));
  }

  void addReview({
    required Food food,
    required int rating,
    required String comment,
  }) {
    final newReview = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      foodId: food.id,
      userName: profile.name,
      rating: rating,
      comment: comment.trim().isEmpty ? 'Tidak ada komentar.' : comment.trim(),
      date: DateTime.now(),
    );

    setState(() {
      final currentReviews = List<Review>.from(reviewsByFoodId[food.id] ?? const <Review>[]);
      currentReviews.insert(0, newReview);
      reviewsByFoodId[food.id] = currentReviews;
    });
  }

  void addToCart(Food food, int quantity) {
    final index = cart.indexWhere((item) => item.food.id == food.id);

    setState(() {
      if (index == -1) {
        cart.add(CartItem(food: food, quantity: quantity));
      } else {
        cart[index].quantity += quantity;
      }
    });
  }

  void changeCartQuantity(Food food, int delta) {
    final index = cart.indexWhere((item) => item.food.id == food.id);
    if (index == -1) return;

    setState(() {
      cart[index].quantity += delta;
      if (cart[index].quantity <= 0) {
        cart.removeAt(index);
      }
    });
  }

  void removeCartItem(Food food) {
    setState(() {
      cart.removeWhere((item) => item.food.id == food.id);
    });
  }

  void placeOrder({
    required String name,
    required String phone,
    required String address,
    required String paymentMethod,
    required String note,
  }) {
    if (cart.isEmpty) return;

    final copiedItems = cart
        .map((item) => CartItem(food: item.food, quantity: item.quantity))
        .toList();

    final deliveryFee = _calculateDeliveryFee(copiedItems);

    setState(() {
      orders.insert(
        0,
        OrderData(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          customerName: name.trim().isEmpty ? profile.name : name.trim(),
          phone: phone.trim().isEmpty ? profile.phone : phone.trim(),
          address: address.trim().isEmpty ? profile.address : address.trim(),
          paymentMethod: paymentMethod,
          note: note.trim().isEmpty ? '-' : note.trim(),
          date: DateTime.now(),
          items: copiedItems,
          deliveryFee: deliveryFee,
        ),
      );

      profile = profile.copyWith(
        name: name.trim().isEmpty ? profile.name : name.trim(),
        phone: phone.trim().isEmpty ? profile.phone : phone.trim(),
        address: address.trim().isEmpty ? profile.address : address.trim(),
      );

      cart.clear();
    });
  }

  int _calculateDeliveryFee(List<CartItem> items) {
    if (items.isEmpty) return 0;

    final restaurantIds = items.map((item) => item.food.restaurantId).toSet();
    int total = 0;

    for (final id in restaurantIds) {
      total += findRestaurantById(id).deliveryFee;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: kOrange,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: isLoggedIn
          ? HomePage(
              profile: profile,
              cartCount: cartCount,
              orders: orders,
              cart: cart,
              favoriteFoodIds: favoriteFoodIds,
              isFavoriteFood: isFavoriteFood,
              getReviews: getReviews,
              getAverageRating: getAverageRating,
              onLogout: logout,
              onAddToCart: addToCart,
              onChangeCartQuantity: changeCartQuantity,
              onRemoveCartItem: removeCartItem,
              onPlaceOrder: placeOrder,
              onUpdateProfile: updateProfile,
              onToggleFavorite: toggleFavorite,
              onAddReview: addReview,
            )
          : LoginPage(onLogin: login),
    );
  }
}
