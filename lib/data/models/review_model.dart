class ReviewModel {
  final String id;
  final String appointmentId;
  final String clientId;
  final String clientName;
  final String barberId;
  final double rating;
  final String? comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.appointmentId,
    required this.clientId,
    required this.clientName,
    required this.barberId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });
}
