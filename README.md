<!-- 🌸 KHAWLAH AL-HEBSHI — reusable animated developer signature -->
<div align="center">

  <img
    src="assets/khawlah-signature-animated.gif"
    alt="Animated floral developer signature for Khawlah Al-Hebshi"
    width="760"
  />

  <br/>

  <img src="https://readme-typing-svg.demolab.com?font=Georgia&weight=500&size=22&duration=2800&pause=900&color=9A3158&center=true&vCenter=true&width=650&lines=Backend+Developer+%7C+Next.js;Flutter+Developer;AI-Assisted+Development+%26+Vibe+Coding;Building+Thoughtful+Digital+Products" alt="Animated developer role text" />

  <br/><br/>

  <a href="https://github.com/khowlah">
    <img src="https://img.shields.io/badge/GitHub-24111D?style=for-the-badge&logo=github&logoColor=E8BFD0" alt="GitHub"/>
  </a>
  <a href="https://linkedin.com/in/khawlah-al-hebshi-12046a38a">
    <img src="https://img.shields.io/badge/LinkedIn-6B3154?style=for-the-badge&logo=linkedin&logoColor=FFFFFF" alt="LinkedIn"/>
  </a>
  <a href="https://khowlah.github.io/Myprotofile">
    <img src="https://img.shields.io/badge/Portfolio-347F7B?style=for-the-badge&logo=firefox&logoColor=FFFFFF" alt="Portfolio"/>
  </a>

  <br/><br/>

  <img src="https://img.shields.io/badge/Next.js-24111D?style=flat-square&logo=nextdotjs&logoColor=F7EAF0" alt="Next.js"/>
  <img src="https://img.shields.io/badge/Flutter-347F7B?style=flat-square&logo=flutter&logoColor=FFFFFF" alt="Flutter"/>
  <img src="https://img.shields.io/badge/AI-9A3158?style=flat-square&logo=openai&logoColor=FFFFFF" alt="AI"/>
  <img src="https://img.shields.io/badge/Vibe_Coding-C49A52?style=flat-square&logo=visualstudiocode&logoColor=24111D" alt="Vibe Coding"/>

  <br/><br/>

  <i>Designed with curiosity. Built with purpose.</i>
  <br/>
  <sub>✦ A little signature from Khawlah ✦</sub>

</div>

---

## About Khawlah

I'm Khawlah Al-Hebshi, a Software Engineering graduate working across backend development with Next.js and cross-platform applications with Flutter. I bring together software engineering, product thinking, and AI-assisted workflows to build practical digital experiences.

I use AI and vibe coding as tools in the development process, while keeping the focus on clear problem-solving, sound structure, and products that serve real needs.

---

<div align="center">
  <sub>🌸 Thanks for stopping by — explore the project below.</sub>
</div>

---

# وصّل | WASSIL — لوحة تحكم إدارة الطلبات

لوحة تحكم عربية متكاملة (**RTL**) لإدارة وعرض طلبات العملاء، مبنية باستخدام **Flutter Web** وتصميم **Material Design 3** حديث وهادئ.

🔗 **الموقع المنشور (Live Demo):** https://wassil-orders-web.web.app

---

## المميزات الرئيسية
- عرض قائمة الطلبات الكاملة (رقم الطلب، اسم العميل، المبلغ، التاريخ، والحالة).
- بطاقات إحصائيات ديناميكية تُحسب مباشرة من البيانات (إجمالي الطلبات، الطلبات الجديدة، الطلبات التي تم توصيلها).
- بحث فوري باسم العميل مع مراعاة المسافات وتطبيع الحروف العربية.
- ترتيب الطلبات حسب التاريخ (الأحدث / الأقدم) أو المبلغ (الأعلى / الأقل) بالتكامل مع البحث دون تعديل القائمة الأصلية.
- دعم كامل لحالات الواجهة: التحميل (`Loading`)، الخطأ مع إعادة المحاولة الفعلية (`Error + Retry`)، والبيانات الفارغة (`Empty`).
- تصميم متجاوب بالكامل (جدول بيانات للكمبيوتر + Sidebar يمين في RTL، وبطاقات مخصصة للجوال مع Drawer).

## التقنيات المستخدمة
- **Flutter Web** & **Dart** (Material 3)
- **JSON** للبيانات التجريبية (`assets/data/orders.json`)
- **flutter_test** لاختبارات الوحدة والواجهة والتكامل
- **Firebase Hosting** للاستضافة والنشر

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
