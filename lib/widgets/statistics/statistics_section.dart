import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../models/order.dart';
import 'summary_card.dart';

/// Displays the three dynamic KPI summary cards derived from [orders].
class StatisticsSection extends StatelessWidget {
  const StatisticsSection({
    super.key,
    required this.orders,
    required this.isMobile,
  });

  final List<Order> orders;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final totalCount = orders.length;
    final newCount =
        orders.where((order) => order.status == OrderStatus.newOrder).length;
    final deliveredCount =
        orders.where((order) => order.status == OrderStatus.delivered).length;

    final cards = [
      SummaryCard(
        title: 'إجمالي الطلبات',
        value: '$totalCount',
        subtitle: 'جميع الطلبات المسجلة',
        icon: Icons.inventory_2_outlined,
        iconColor: AppColors.primary,
        iconBackground: AppColors.background,
      ),
      SummaryCard(
        title: 'الطلبات الجديدة',
        value: '$newCount',
        subtitle: 'بانتظار التجهيز والشحن',
        icon: Icons.fiber_new_rounded,
        iconColor: AppColors.statusNewText,
        iconBackground: AppColors.statusNewBg,
      ),
      SummaryCard(
        title: 'الطلبات التي تم توصيلها',
        value: '$deliveredCount',
        subtitle: 'مكتملة التسليم بنجاح',
        icon: Icons.check_circle_outline_rounded,
        iconColor: AppColors.statusDeliveredText,
        iconBackground: AppColors.statusDeliveredBg,
      ),
    ];

    if (isMobile) {
      return Column(
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            cards[i],
            if (i < cards.length - 1)
              const SizedBox(height: AppConstants.spaceSm),
          ],
        ],
      );
    }

    return Row(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          Expanded(child: cards[i]),
          if (i < cards.length - 1) const SizedBox(width: AppConstants.spaceMd),
        ],
      ],
    );
  }
}
