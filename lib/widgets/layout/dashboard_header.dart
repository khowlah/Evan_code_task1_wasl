import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';

/// Top header displaying the page title, welcome subtitle, and current date.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.isCompact,
    this.onMenuPressed,
    DateTime? currentDate,
  }) : _currentDate = currentDate;

  final bool isCompact;
  final VoidCallback? onMenuPressed;
  final DateTime? _currentDate;

  @override
  Widget build(BuildContext context) {
    final formattedDate = Formatters.formatDate(_currentDate ?? DateTime.now());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (onMenuPressed != null) ...[
          IconButton(
            onPressed: onMenuPressed,
            icon: const Icon(Icons.menu_rounded, color: AppColors.primary),
            tooltip: 'القائمة',
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: const BorderSide(color: AppColors.border),
              ),
            ),
          ),
          const SizedBox(width: AppConstants.spaceMd),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppConstants.dashboardTitle,
                style: isCompact
                    ? AppTextStyles.pageTitle.copyWith(fontSize: 22)
                    : AppTextStyles.pageTitle,
              ),
              const SizedBox(height: 2),
              Text(
                AppConstants.dashboardWelcome,
                style: AppTextStyles.bodySecondary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (!isCompact) ...[
          const SizedBox(width: AppConstants.spaceLg),
          _DateChip(label: formattedDate),
        ],
      ],
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceLg,
        vertical: AppConstants.spaceSm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.calendar_today_rounded,
            size: 16,
            color: AppColors.secondary,
          ),
          const SizedBox(width: AppConstants.spaceSm),
          Text(label, style: AppTextStyles.body),
        ],
      ),
    );
  }
}
