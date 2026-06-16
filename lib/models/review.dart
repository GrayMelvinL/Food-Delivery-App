class Review {
  final String id;
  final String foodId;
  final String userName;
  final int rating;
  final String comment;
  final DateTime date;

  const Review({
    required this.id,
    required this.foodId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
