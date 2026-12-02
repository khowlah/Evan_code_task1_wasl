import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/order.dart';

/// Color-coded pill badge representing an [OrderStatus].
class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({
    super.key,
    required this.status,
    this.label,
  });

  final OrderStatus status;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (status) {
      OrderStatus.newOrder => (
          AppColors.statusNewBg,
          AppColors.statusNewText,
        ),
      OrderStatus.onTheWay => (
          AppColors.statusOnTheWayBg,
          AppColors.statusOnTheWayText,
        ),
      OrderStatus.delivered => (
          AppColors.statusDeliveredBg,
          AppColors.statusDeliveredText,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceMd,
        vertical: AppConstants.spaceXs + 2,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusSm),
      ),
      child: Text(
        label ?? status.arabicLabel,
        style: AppTextStyles.caption.copyWith(
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
