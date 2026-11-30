import 'package:json_annotation/json_annotation.dart';

part 'review_gen.g.dart'; // the generator writes this file

@JsonSerializable()
class ReviewGen {
  const ReviewGen({
    required this.rating,
    required this.comment,
    required this.reviewerName,
    required this.date,
  });

  final int rating;
  final String comment;
  final String reviewerName;
  final DateTime date;

  factory ReviewGen.fromJson(Map<String, dynamic> json) => _$ReviewGenFromJson(json);
  Map<String, dynamic> toJson() => _$ReviewGenToJson(this);
}
