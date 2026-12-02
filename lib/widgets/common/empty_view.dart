import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Empty state view used for both empty datasets and zero search matches.
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.title,
    required this.description,
    this.icon = Icons.search_off_rounded,
    this.onReset,
    this.resetLabel,
  });

  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onReset;
  final String? resetLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceLg,
          vertical: AppConstants.spaceXxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.hoverBg,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              ),
              child: Icon(
                icon,
                color: AppColors.secondaryText,
                size: 28,
              ),
            ),
            const SizedBox(height: AppConstants.spaceLg),
            Text(
              title,
              style: AppTextStyles.sectionTitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.spaceXs),
            Text(
              description,
              style: AppTextStyles.bodySecondary,
              textAlign: TextAlign.center,
            ),
            if (onReset != null && resetLabel != null) ...[
              const SizedBox(height: AppConstants.spaceLg),
              OutlinedButton(
                onPressed: onReset,
                child: Text(resetLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
