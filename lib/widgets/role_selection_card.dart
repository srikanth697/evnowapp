import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_typography.dart';

class RoleSelectionCard extends StatelessWidget {
  final Color borderColor;
  final Color backgroundColor;
  final Gradient? gradient;
  final Color? iconBackgroundColor;
  final Widget leadingIcon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RoleSelectionCard({
    super.key,
    required this.borderColor,
    required this.backgroundColor,
    this.gradient,
    this.iconBackgroundColor,
    required this.leadingIcon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: borderColor, width: 1.4),
          gradient: gradient,
          color: gradient == null ? backgroundColor : null,
          boxShadow: [
            BoxShadow(
              color: borderColor.withOpacity(0.45),
              blurRadius: 38,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 96),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: iconBackgroundColor ?? Colors.black.withOpacity(0.18),
                  ),
                  child: Center(child: leadingIcon),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: AppTypography.h2,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
