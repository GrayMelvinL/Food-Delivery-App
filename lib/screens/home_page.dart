import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../data/restaurant_data.dart';
import '../models/cart_item.dart';
import '../models/food.dart';
import '../models/order_data.dart';
import '../models/restaurant.dart';
import '../models/review.dart';
import '../models/user_profile.dart';
import '../utils/app_colors.dart';
import '../widgets/banner_slider.dart';
import '../widgets/category_row.dart';
import '../widgets/food_horizontal_list.dart';
import '../widgets/food_vertical_list.dart';
import '../widgets/recently_added_row.dart';
import '../widgets/restaurant_horizontal_list.dart';
import '../widgets/search_header.dart';
import '../widgets/section_title.dart';
import 'cart_page.dart';
import 'category_page.dart';
import 'favorite_page.dart';
import 'food_detail_page.dart';
import 'my_order_page.dart';
import 'profile_page.dart';
import 'restaurant_detail_page.dart';
import 'restaurant_list_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  final UserProfile profile;
  final int cartCount;
  final List<OrderData> orders;
  final List<CartItem> cart;
  final Set<String> favoriteFoodIds;
  final bool Function(String foodId) isFavoriteFood;
  final List<Review> Function(String foodId) getReviews;
  final double Function(Food food) getAverageRating;
  final VoidCallback onLogout;
  final void Function(Food food, int quantity) onAddToCart;
  final void Function(Food food, int delta) onChangeCartQuantity;
  final void Function(Food food) onRemoveCartItem;
  final void Function({
    required String name,
    required String phone,
    required String address,
    required String paymentMethod,
    required String note,
  }) onPlaceOrder;
  final void Function(UserProfile profile) onUpdateProfile;
  final void Function(Food food) onToggleFavorite;
  final void Function({
    required Food food,
    required int rating,
    required String comment,
  }) onAddReview;

  const HomePage({
    super.key,
    required this.profile,
    required this.cartCount,
    required this.orders,
    required this.cart,
    required this.favoriteFoodIds,
    required this.isFavoriteFood,
    required this.getReviews,
    required this.getAverageRating,
    required this.onLogout,
    required this.onAddToCart,
    required this.onChangeCartQuantity,
    required this.onRemoveCartItem,
    required this.onPlaceOrder,
    required this.onUpdateProfile,
    required this.onToggleFavorite,
    required this.onAddReview,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () => openCart(context),
                icon: const Icon(Icons.shopping_basket),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 8,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: createDrawer(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchHeader(onTap: () => openSearch(context)),
            const SizedBox(height: 10),
            BannerSlider(onFoodTap: (food) => openDetail(context, food)),
            SectionTitle(
              title: 'Daftar Restoran',
              large: true,
              actionText: 'Lihat Semua',
              onActionTap: () => openRestaurantList(context),
            ),
            RestaurantHorizontalList(
              restaurants: restaurants,
              onTap: (restaurant) => openRestaurantDetail(context, restaurant),
            ),
            const SectionTitle(title: 'Recently Added', large: true),
            RecentlyAddedRow(onCategoryTap: (name) => openCategory(context, name)),
            const SectionTitle(title: 'Food Category', large: true),
            CategoryRow(onCategoryTap: (name) => openCategory(context, name)),
            const SectionTitle(title: 'Popular Food'),
            FoodHorizontalList(
              foodList: foods.where((food) => food.isPopular).toList(),
              onTap: (food) => openDetail(context, food),
              isFavoriteFood: isFavoriteFood,
              onFavoriteTap: onToggleFavorite,
              getAverageRating: getAverageRating,
            ),
            const SectionTitle(title: 'For You'),
            FoodVerticalList(
              foodList: foods,
              onTap: (food) => openDetail(context, food),
              isFavoriteFood: isFavoriteFood,
              onFavoriteTap: onToggleFavorite,
              getAverageRating: getAverageRating,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget createDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.white),
            accountName: Text(profile.name, style: const TextStyle(color: kTextDark)),
            accountEmail: Text(profile.email, style: const TextStyle(color: kTextDark)),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: kOrangeLight,
              child: Icon(Icons.person, color: kOrange, size: 38),
            ),
          ),
          drawerTile(
            context,
            icon: Icons.home,
            title: 'Home',
            onTap: () => Navigator.pop(context),
          ),
          drawerTile(
            context,
            icon: Icons.restaurant,
            title: 'Daftar Restoran',
            onTap: () {
              Navigator.pop(context);
              openRestaurantList(context);
            },
          ),
          drawerTile(
            context,
            icon: Icons.favorite,
            title: 'Favorite',
            onTap: () {
              Navigator.pop(context);
              openFavorite(context);
            },
          ),
          drawerTile(
            context,
            icon: Icons.shopping_basket,
            title: 'Keranjang Belanja',
            onTap: () {
              Navigator.pop(context);
              openCart(context);
            },
          ),
          drawerTile(
            context,
            icon: Icons.receipt_long,
            title: 'Order History',
            onTap: () {
              Navigator.pop(context);
              openOrders(context);
            },
          ),
          drawerTile(
            context,
            icon: Icons.person,
            title: 'Profile User',
            onTap: () {
              Navigator.pop(context);
              openProfile(context);
            },
          ),
          drawerTile(
            context,
            icon: Icons.logout,
            title: 'Logout',
            onTap: onLogout,
          ),
        ],
      ),
    );
  }

  Widget drawerTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.orangeAccent),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      title: Text(title),
      onTap: onTap,
    );
  }

  void openDetail(BuildContext context, Food food) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FoodDetailPage(
          food: food,
          onAddToCart: onAddToCart,
          isFavoriteFood: isFavoriteFood,
          onToggleFavorite: onToggleFavorite,
          getReviews: getReviews,
          getAverageRating: getAverageRating,
          onAddReview: onAddReview,
        ),
      ),
    );
  }

  void openSearch(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchPage(
          onFoodTap: (food) => openDetail(context, food),
          isFavoriteFood: isFavoriteFood,
          onFavoriteTap: onToggleFavorite,
          getAverageRating: getAverageRating,
        ),
      ),
    );
  }

  void openCategory(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryPage(
          category: category,
          onFoodTap: (food) => openDetail(context, food),
          isFavoriteFood: isFavoriteFood,
          onFavoriteTap: onToggleFavorite,
          getAverageRating: getAverageRating,
        ),
      ),
    );
  }

  void openRestaurantList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RestaurantListPage(
          onRestaurantTap: (restaurant) => openRestaurantDetail(context, restaurant),
        ),
      ),
    );
  }

  void openRestaurantDetail(BuildContext context, Restaurant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RestaurantDetailPage(
          restaurant: restaurant,
          onFoodTap: (food) => openDetail(context, food),
          isFavoriteFood: isFavoriteFood,
          onFavoriteTap: onToggleFavorite,
          getAverageRating: getAverageRating,
        ),
      ),
    );
  }

  void openFavorite(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FavoritePage(
          favoriteFoodIds: favoriteFoodIds,
          onFoodTap: (food) => openDetail(context, food),
          onFavoriteTap: onToggleFavorite,
          isFavoriteFood: isFavoriteFood,
          getAverageRating: getAverageRating,
        ),
      ),
    );
  }

  void openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartPage(
          cart: cart,
          profile: profile,
          onChangeQuantity: onChangeCartQuantity,
          onRemove: onRemoveCartItem,
          onPlaceOrder: onPlaceOrder,
        ),
      ),
    );
  }

  void openOrders(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MyOrderPage(
          orders: orders,
          onAddReview: onAddReview,
        ),
      ),
    );
  }

  void openProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfilePage(
          profile: profile,
          onSave: onUpdateProfile,
        ),
      ),
    );
  }
}
