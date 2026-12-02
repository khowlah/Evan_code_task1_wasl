import 'package:flutter/material.dart';

/// Approved color tokens for WASSIL Logistics Dashboard.
abstract final class AppColors {
  static const Color primary = Color(0xFF17324D);
  static const Color secondary = Color(0xFF16A6A1);
  static const Color accent = Color(0xFFF59E0B);

  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color sidebarActiveBg = Color(0xFFF0F9FF);

  static const Color textPrimary = Color(0xFF1E293B);
  static const Color primaryText = textPrimary;
  static const Color textSecondary = Color(0xFF64748B);
  static const Color secondaryText = textSecondary;

  static const Color border = Color(0xFFE2E8F0);
  static const Color rowHover = Color(0xFFF8FAFC);
  static const Color hoverBg = rowHover;

  // Order status badge tokens
  static const Color statusNewBg = Color(0xFFFFF4DB);
  static const Color statusNewText = Color(0xFFB7791F);

  static const Color statusOnTheWayBg = Color(0xFFE8F1FF);
  static const Color statusOnTheWayText = Color(0xFF2563EB);

  static const Color statusDeliveredBg = Color(0xFFDCFCE7);
  static const Color statusDeliveredText = Color(0xFF15803D);

  static const Color errorBg = Color(0xFFFEE2E2);
  static const Color errorText = Color(0xFFB91C1C);
  static const Color error = errorText;
}
