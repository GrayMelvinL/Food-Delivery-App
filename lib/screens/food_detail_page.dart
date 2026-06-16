import 'package:flutter/material.dart';

import '../data/food_data.dart';
import '../models/food.dart';
import '../models/review.dart';
import '../utils/app_colors.dart';
import '../utils/currency_formatter.dart';
import '../widgets/food_horizontal_list.dart';
import '../widgets/section_title.dart';

class FoodDetailPage extends StatefulWidget {
  final Food food;
  final void Function(Food food, int quantity) onAddToCart;
  final bool Function(String foodId) isFavoriteFood;
  final void Function(Food food) onToggleFavorite;
  final List<Review> Function(String foodId) getReviews;
  final double Function(Food food) getAverageRating;
  final void Function({
    required Food food,
    required int rating,
    required String comment,
  }) onAddReview;

  const FoodDetailPage({
    super.key,
    required this.food,
    required this.onAddToCart,
    required this.isFavoriteFood,
    required this.onToggleFavorite,
    required this.getReviews,
    required this.getAverageRating,
    required this.onAddReview,
  });

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final isFavorite = widget.isFavoriteFood(widget.food.id);
    final reviews = widget.getReviews(widget.food.id);
    final averageRating = widget.getAverageRating(widget.food);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.network(
                    widget.food.image,
                    width: double.infinity,
                    height: 310,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: kOrange),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : kOrange,
                        ),
                        onPressed: () {
                          widget.onToggleFavorite(widget.food);
                          setState(() {});

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite
                                    ? '${widget.food.name} dihapus dari favorit'
                                    : '${widget.food.name} ditambahkan ke favorit',
                              ),
                              backgroundColor: kOrange,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: kOrange,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.storefront, color: Colors.black38, size: 18),
                        const SizedBox(width: 5),
                        Text(
                          widget.food.restaurantName,
                          style: const TextStyle(color: Colors.black45),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.timer, color: Colors.black38, size: 18),
                        const SizedBox(width: 5),
                        Text(
                          '${widget.food.preparationMinutes} min',
                          style: const TextStyle(color: Colors.black45),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          rupiah(widget.food.price),
                          style: const TextStyle(
                            fontSize: 25,
                            color: kOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: kOrange,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: quantity == 1
                                    ? null
                                    : () => setState(() => quantity--),
                                icon: const Icon(Icons.remove, color: Colors.white),
                              ),
                              Text(
                                '$quantity',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () => setState(() => quantity++),
                                icon: const Icon(Icons.add, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.food.description,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black38,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (index) => Icon(
                            index < averageRating.round()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$averageRating (${reviews.length} review)',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: kOrange),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: showReviewDialog,
                        icon: const Icon(Icons.rate_review, color: kOrange),
                        label: const Text(
                          'Tulis Rating & Review',
                          style: TextStyle(
                            color: kOrange,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: kOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          widget.onAddToCart(widget.food, quantity);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${widget.food.name} masuk ke keranjang'),
                              backgroundColor: kOrange,
                            ),
                          );
                        },
                        child: const Text(
                          'Add To Cart',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    buildReviewSection(reviews),
                    const SizedBox(height: 24),
                    const SectionTitle(title: 'Menu Lainnya'),
                  ],
                ),
              ),
              FoodHorizontalList(
                foodList: foods
                    .where((food) => food.id != widget.food.id)
                    .take(4)
                    .toList(),
                onTap: (food) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FoodDetailPage(
                        food: food,
                        onAddToCart: widget.onAddToCart,
                        isFavoriteFood: widget.isFavoriteFood,
                        onToggleFavorite: widget.onToggleFavorite,
                        getReviews: widget.getReviews,
                        getAverageRating: widget.getAverageRating,
                        onAddReview: widget.onAddReview,
                      ),
                    ),
                  );
                },
                isFavoriteFood: widget.isFavoriteFood,
                onFavoriteTap: (food) {
                  widget.onToggleFavorite(food);
                  setState(() {});
                },
                getAverageRating: widget.getAverageRating,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReviewSection(List<Review> reviews) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Review Pengguna',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextDark,
              ),
            ),
            Text(
              '${reviews.length} review',
              style: const TextStyle(color: Colors.black45),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (reviews.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'Belum ada review untuk makanan ini.',
              style: TextStyle(color: Colors.black45),
            ),
          )
        else
          ...reviews.map(buildReviewItem),
      ],
    );
  }

  Widget buildReviewItem(Review review) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: kOrangeLight,
                child: Icon(Icons.person, color: kOrange, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  review.userName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < review.rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            review.comment,
            style: const TextStyle(color: Colors.black54, height: 1.4),
          ),
        ],
      ),
    );
  }

  void showReviewDialog() {
    int selectedRating = 5;
    final commentController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Beri Rating & Review'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.food.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: kOrange,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => IconButton(
                          onPressed: () {
                            setDialogState(() => selectedRating = index + 1);
                          },
                          icon: Icon(
                            index < selectedRating
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: commentController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Tulis komentar makanan...',
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kOrange),
                  onPressed: () {
                    widget.onAddReview(
                      food: widget.food,
                      rating: selectedRating,
                      comment: commentController.text,
                    );
                    Navigator.pop(dialogContext);
                    setState(() {});

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Review berhasil ditambahkan.'),
                        backgroundColor: kOrange,
                      ),
                    );
                  },
                  child: const Text('Simpan', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    ).then((_) => commentController.dispose());
  }
}
