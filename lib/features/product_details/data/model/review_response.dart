import 'package:json_annotation/json_annotation.dart';

part 'review_response.g.dart';

@JsonSerializable()
class ReviewResponse {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String productId;
  final double rating;
  final String comment;
  final String createdAt;

  const ReviewResponse({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.productId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory ReviewResponse.fromJson(Map<String, dynamic> json) =>
      _$ReviewResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewResponseToJson(this);
}