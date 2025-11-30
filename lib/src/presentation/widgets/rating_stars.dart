import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingStars extends StatelessWidget {
  final double rating; // 0–5 o lo que uses

  const RatingStars({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final rounded = rating.round();

    return Row(
      children: [
        ...List.generate(5, (i) {
          return Icon(
            i < rounded ? Icons.star : Icons.star_border,
            size: 20,
            color: AppColors.rating,
          );
        }),
        const SizedBox(width: 6),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
