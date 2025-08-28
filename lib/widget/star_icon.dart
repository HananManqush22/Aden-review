import 'package:aden_review/config/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class StarIcon extends StatelessWidget {
  const StarIcon({super.key, required this.value});
  final double value;
  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
        rating: value,
        itemSize: 20,
        unratedColor: lableColor,
        itemBuilder: (_, __) => const Icon(
              Icons.star,
              color: primaryColor,
            ));
  }
}
