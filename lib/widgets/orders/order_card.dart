import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../models/order.dart';
import 'order_status_badge.dart';

/// Mobile-optimized card displaying a single order's summary without overflow.
class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
  });

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  order.id,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const Spacer(),
                OrderStatusBadge(
                  status: order.status,
                  label: order.statusAr,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Text(
              order.customer,
              style: AppTextStyles.sectionTitle.copyWith(fontSize: 16),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppConstants.spaceSm),
            const Divider(height: 1),
            const SizedBox(height: AppConstants.spaceSm),
            Row(
              children: [
                const Icon(
                  Icons.payments_outlined,
                  size: 16,
                  color: AppColors.secondary,
                ),
                const SizedBox(width: AppConstants.spaceXs),
                Text(
                  Formatters.formatAmount(order.total, currency: order.currency),
                  style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                const Icon(
                  Icons.schedule_rounded,
                  size: 15,
                  color: AppColors.secondaryText,
                ),
                const SizedBox(width: AppConstants.spaceXs),
                Flexible(
                  child: Text(
                    Formatters.formatDate(order.createdAt),
                    style: AppTextStyles.caption,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
