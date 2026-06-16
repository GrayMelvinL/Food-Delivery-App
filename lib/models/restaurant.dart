class Restaurant {
  final String id;
  final String name;
  final String image;
  final String address;
  final String category;
  final double rating;
  final int deliveryMinutes;
  final int deliveryFee;
  final String description;

  const Restaurant({
    required this.id,
    required this.name,
    required this.image,
    required this.address,
    required this.category,
    required this.rating,
    required this.deliveryMinutes,
    required this.deliveryFee,
    required this.description,
  });
}
