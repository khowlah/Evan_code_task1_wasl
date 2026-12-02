import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../models/order.dart';
import 'order_status_badge.dart';

/// Desktop data table displaying all visible orders cleanly without horizontal overflow.
class OrdersTable extends StatelessWidget {
  const OrdersTable({
    super.key,
    required this.orders,
  });

  final List<Order> orders;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.rowHover,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceLg,
              vertical: AppConstants.spaceMd,
            ),
            child: const Row(
              children: [
                Expanded(flex: 2, child: _HeaderCell('رقم الطلب')),
                Expanded(flex: 3, child: _HeaderCell('اسم العميل')),
                Expanded(flex: 2, child: _HeaderCell('المبلغ')),
                Expanded(flex: 3, child: _HeaderCell('التاريخ')),
                Expanded(flex: 2, child: _HeaderCell('الحالة')),
              ],
            ),
          ),
          const Divider(height: 1),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orders.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final order = orders[index];
              return _OrderTableRow(order: order);
            },
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppTextStyles.caption.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textSecondary,
      ),
    );
  }
}

class _OrderTableRow extends StatefulWidget {
  const _OrderTableRow({required this.order});

  final Order order;

  @override
  State<_OrderTableRow> createState() => _OrderTableRowState();
}

class _OrderTableRowState extends State<_OrderTableRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final order = widget.order;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _isHovered ? AppColors.rowHover : AppColors.surface,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceLg,
          vertical: AppConstants.spaceMd,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                order.id,
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                order.customer,
                style: AppTextStyles.body,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                Formatters.formatAmount(order.total, currency: order.currency),
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                Formatters.formatDateTime(order.createdAt),
                style: AppTextStyles.bodySecondary,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 2,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: OrderStatusBadge(
                  status: order.status,
                  label: order.statusAr,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
