class ReviewEntity {
  final String id;
  final String userName;
  final String comment;
  final double rating;
  final DateTime date;

  ReviewEntity({
    required this.id,
    required this.userName,
    required this.comment,
    required this.rating,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userName': userName,
      'comment': comment,
      'rating': rating,
      'date': date.toIso8601String(),
    };
  }

  factory ReviewEntity.fromMap(Map<String, dynamic> map) {
    return ReviewEntity(
      id: map['id'] ?? '',
      userName: map['userName'] ?? '',
      comment: map['comment'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
    );
  }
}
