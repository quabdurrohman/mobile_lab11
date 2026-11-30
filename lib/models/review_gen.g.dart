// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_gen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewGen _$ReviewGenFromJson(Map<String, dynamic> json) => ReviewGen(
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String,
  reviewerName: json['reviewerName'] as String,
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$ReviewGenToJson(ReviewGen instance) => <String, dynamic>{
  'rating': instance.rating,
  'comment': instance.comment,
  'reviewerName': instance.reviewerName,
  'date': instance.date.toIso8601String(),
};
