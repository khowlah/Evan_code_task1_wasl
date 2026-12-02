import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/order.dart';

/// Dropdown selector for sorting orders by date or total amount.
class OrdersSortDropdown extends StatelessWidget {
  const OrdersSortDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final OrderSortOption value;
  final ValueChanged<OrderSortOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<OrderSortOption>(
      initialValue: value,
      isExpanded: true,
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.secondaryText,
      ),
      style: AppTextStyles.body,
      decoration: const InputDecoration(
        prefixIcon: Icon(
          Icons.sort_rounded,
          color: AppColors.secondaryText,
          size: 20,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConstants.spaceMd,
          vertical: AppConstants.spaceMd,
        ),
      ),
      items: OrderSortOption.values
          .map(
            (option) => DropdownMenuItem<OrderSortOption>(
              value: option,
              child: Text(
                option.label,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(growable: false),
      onChanged: (selected) {
        if (selected != null) {
          onChanged(selected);
        }
      },
    );
  }
}
