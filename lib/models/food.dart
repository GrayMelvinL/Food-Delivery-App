class Food {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String name;
  final String category;
  final String image;
  final String description;
  final int price;
  final double rating;
  final int preparationMinutes;
  final bool isNew;
  final bool isPopular;

  const Food({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.name,
    required this.category,
    required this.image,
    required this.description,
    required this.price,
    required this.rating,
    required this.preparationMinutes,
    this.isNew = false,
    this.isPopular = false,
  });
}
