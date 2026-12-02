import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Navigation sidebar displayed on the right in RTL desktop layout or inside a drawer.
class DashboardSidebar extends StatelessWidget {
  const DashboardSidebar({
    super.key,
    this.activeIndex = 0,
    this.onSelectSection,
  });

  final int activeIndex;
  final ValueChanged<int>? onSelectSection;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppConstants.sidebarWidth,
      color: AppColors.primary,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceLg,
        vertical: AppConstants.spaceXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: const Icon(
                  Icons.local_shipping_rounded,
                  color: AppColors.surface,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appTitle,
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: AppColors.surface,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      AppConstants.appSubtitle,
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.surface.withValues(alpha: 0.7),
                        letterSpacing: 1.2,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceXxl),
          _SidebarNavItem(
            icon: Icons.dashboard_rounded,
            label: AppConstants.dashboardTitle,
            isSelected: activeIndex == 0,
            onTap: () => onSelectSection?.call(0),
          ),
          const SizedBox(height: AppConstants.spaceSm),
          _SidebarNavItem(
            icon: Icons.receipt_long_rounded,
            label: AppConstants.ordersNavLabel,
            isSelected: activeIndex == 1,
            onTap: () => onSelectSection?.call(1),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.companyTagline,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.surface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  AppConstants.companyFooter,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.surface.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarNavItem extends StatelessWidget {
  const _SidebarNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.secondary.withValues(alpha: 0.2)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        hoverColor: AppColors.surface.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spaceMd,
            vertical: AppConstants.spaceMd,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected
                    ? AppColors.secondary
                    : AppColors.surface.withValues(alpha: 0.8),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.surface,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
