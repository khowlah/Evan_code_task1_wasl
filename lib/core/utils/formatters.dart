/// Formatting helpers for currency amounts and Arabic dates.
abstract final class Formatters {
  static const List<String> _arabicMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  /// Formats an integer or numeric amount with thousand separators and currency.
  static String formatAmount(num amount, {String currency = 'YER'}) {
    final rounded = amount.round();
    final digits = rounded.abs().toString();
    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      final reverseIndex = digits.length - i;
      if (i > 0 && reverseIndex % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }

    final sign = rounded < 0 ? '-' : '';
    final currencyLabel = currency == 'YER' ? 'ر.ي' : currency;
    return '$sign${buffer.toString()} $currencyLabel';
  }

  /// Formats a [DateTime] as `DD شهر YYYY` (e.g. `01 نوفمبر 2026`).
  static String formatDate(DateTime date) {
    final local = date.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = _arabicMonths[local.month - 1];
    return '$day $month ${local.year}';
  }

  /// Formats a [DateTime] with date and 12-hour time in Arabic.
  static String formatDateTime(DateTime date) {
    final local = date.toLocal();
    final period = local.hour >= 12 ? 'م' : 'ص';
    final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    return '${formatDate(local)} • $hour12:$minute $period';
  }
}
