import 'dart:convert';
import 'dart:io';

import 'package:api_catalog/models/review.dart';
import 'package:api_catalog/models/review_gen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('generated and hand-written Review parse the same', () {
    final json = jsonDecode(File('test/fixtures/product.json').readAsStringSync())
        as Map<String, dynamic>;
    final first = (json['reviews'] as List).first as Map<String, dynamic>;

    final hand = Review.fromJson(first);
    final gen = ReviewGen.fromJson(first);

    expect(gen.rating, hand.rating);
    expect(gen.comment, hand.comment);
    expect(gen.reviewerName, hand.reviewerName);
    expect(gen.date, hand.date);
  });
}
