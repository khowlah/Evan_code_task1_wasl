# وصّل | WASSIL — لوحة تحكم إدارة الطلبات

لوحة تحكم عربية متكاملة (RTL) لإدارة وعرض طلبات العملاء، مبنية باستخدام **Flutter Web** وتصميم **Material Design** حديث وهادئ.

## المميزات
- عرض قائمة الطلبات مع رقم الطلب، اسم العميل، المبلغ، التاريخ، والحالة.
- بطاقات إحصائيات ديناميكية (إجمالي الطلبات، الطلبات الجديدة، الطلبات التي تم توصيلها).
- بحث فوري باسم العميل مع مراعاة المسافات والنص العربي.
- ترتيب الطلبات حسب التاريخ (الأحدث / الأقدم) أو المبلغ (الأعلى / الأقل) بالتكامل مع البحث.
- دعم كامل لحالات الواجهة: التحميل (`Loading`)، الخطأ مع إعادة المحاولة (`Error + Retry`)، والبيانات الفارغة (`Empty`).
- تصميم متجاوب بالكامل (جدول للكمبيوتر + بطاقات مخصصة للجوال).

## التقنيات المستخدمة
- Flutter Web & Dart (Material 3)
- JSON للأصول التجريبية (`assets/data/orders.json`)
- `flutter_test` لاختبارات الوحدة والواجهة والتكامل

## متطلبات التشغيل
- Flutter SDK (`>= 3.41.0`)
- Dart SDK (`^3.11.0`)
- متصفح حديث (Chrome / Edge)

## التثبيت والتشغيل
```bash
flutter pub get
flutter run -d chrome
```

## تشغيل الاختبارات والتحليل
```bash
flutter analyze
flutter test
```

## بناء نسخة الإنتاج (Web)
```bash
flutter build web --release
```
تُخرج ملفات الإنتاج في المجلد `build/web`.

## هيكل المشروع
```text
lib/
  main.dart
  core/
    constants/app_constants.dart
    theme/
      app_colors.dart
      app_text_styles.dart
      app_theme.dart
    utils/formatters.dart
  models/order.dart
  services/order_service.dart
  screens/orders_screen.dart
  widgets/
    common/
    layout/
    orders/
    statistics/
assets/
  data/orders.json
test/
  models/
  services/
  widgets/
```

## مصدر البيانات
تُقرأ البيانات من الملف المحلي `assets/data/orders.json` (22 طلباً تجريبياً) عبر `rootBundle.loadString()`.

## روابط التسليم
- **GitHub:** يُضاف بعد الرفع إلى المستودع
- **الموقع المنشور (Firebase Hosting):** https://wassil-orders-web.web.app
