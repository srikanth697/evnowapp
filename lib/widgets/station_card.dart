import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_typography.dart';

class StationCard extends StatelessWidget {
  final String name;
  final String distanceAndPrice;
  final double rating;
  final String availabilityLabel;
  final Color availabilityColor;
  final VoidCallback? onTap;

  const StationCard({
    super.key,
    required this.name,
    required this.distanceAndPrice,
    required this.rating,
    required this.availabilityLabel,
    required this.availabilityColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.surfaceCard,
          border: Border.all(
            color: AppColors.borderDefault,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.black.withOpacity(0.2),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  color: AppColors.neonGreen,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTypography.h2.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      distanceAndPrice,
                      style: AppTypography.body,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 16,
                          color: AppColors.neonGreen,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(1),
                          style: AppTypography.body,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: availabilityColor,
                ),
                child: Text(
                  availabilityLabel,
                  style: AppTypography.body.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
