/// Central application constants, layout tokens, and UI copy.
abstract final class AppConstants {
  static const String appName = 'وصّل';
  static const String appTitle = 'وصّل';
  static const String appNameEn = 'WASSIL';
  static const String appSubtitle = 'WASSIL';
  static const String companyTagline = 'وصّل للخدمات اللوجستية';
  static const String companyFooter = 'نظام إدارة الطلبات والتوصيل السريع';

  static const String ordersAssetPath = 'assets/data/orders.json';

  // Responsive breakpoints
  static const double mobileBreakpoint = 768.0;
  static const double tabletBreakpoint = 640.0;
  static const double desktopBreakpoint = 960.0;
  static const double sidebarWidth = 250.0;

  // Spacing & radius tokens
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;

  static const double spaceXs = spacingXs;
  static const double spaceSm = spacingSm;
  static const double spaceMd = spacingMd;
  static const double spaceLg = spacingLg;
  static const double spaceXl = spacingXl;
  static const double spaceXxl = 40.0;

  static const double radiusSm = 10.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;

  // Dashboard copy
  static const String dashboardTitle = 'لوحة التحكم';
  static const String dashboardWelcome = 'أهلاً بك في إدارة طلبات وصّل';
  static const String ordersNavLabel = 'الطلبات';
  static const String ordersSectionTitle = 'قائمة الطلبات';
  static const String searchHint = 'ابحث باسم العميل...';

  // State messages
  static const String loadingMessage = 'جاري تحميل الطلبات...';
  static const String errorTitle = 'تعذر تحميل الطلبات';
  static const String errorDescription =
      'حدث خطأ أثناء قراءة بيانات الطلبات. يرجى المحاولة مرة أخرى.';
  static const String retryButtonLabel = 'إعادة المحاولة';
  static const String retryLabel = retryButtonLabel;

  static const String emptySearchTitle = 'لم نعثر على أي طلبات';
  static const String emptySearchDescription = 'جرّب البحث باسم زبون آخر.';
  static const String emptyDataTitle = 'لا توجد طلبات حالياً';
  static const String emptyDataDescription =
      'ستظهر الطلبات هنا فور إضافتها إلى النظام.';
}
