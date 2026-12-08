# Flutter الدرس 1 — Introduction · مقدمة

أول تطبيق في سلسلة Flutter من قناة **Mobile App A to Z**. المشروع ده هو نهاية الدرس الأول: أصغر تطبيق Flutter كامل، وفيه الشجرة اللي الدرس بيشرحها.

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-1/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

- `lib/main.dart` — كل التطبيق: `main` بتنادي `runApp`، و `MyApp` بترجع `MaterialApp` جواه `Scaffold`، والـ `body` فيها `Center` جواه `Text`.
- `test/widget_test.dart` — اختبار بيتأكد إن الشاشة فيها العنوان والنص.

الشجرة اللي في الدرس:

```
runApp
└── MyApp (StatelessWidget)
    └── MaterialApp
        └── Scaffold
            ├── AppBar (title: 'A to Z')
            └── body: Center
                └── Text ('Hello Flutter')
```

## المتطلبات

- Flutter SDK (الدرس اتعمل على Flutter 3.50.2 و Dart 3.14.2).
- أي محرر، ويفضَّل VS Code مع إضافة Flutter.
- تشغيل على Chrome مش محتاج أندرويد ستوديو ولا محاكي.

## التشغيل

```bash
flutter --version
flutter pub get
flutter run -d chrome
```

أو على جهاز أو محاكي متوصل:

```bash
flutter devices
flutter run -d <device-id>
```

الاختبار والبناء للويب:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. اعمل مشروع جديد بـ `flutter create`.
2. غيّر عنوان الـ `AppBar` والنص اللي في الـ `body`.
3. جرّب **hot reload** بعد تغيير النص، وجرّب **hot restart** بعد تغيير متغير أو constructor، ولاحظ الفرق.

## ملاحظات

- `const` على `MaterialApp` و `Scaffold` و `Text` مقصودة: الـ widget مش هيتغير، ففلتر مش بيعيد بناءه.
- ترتيب الكود هو ترتيب الشجرة على الشاشة، من بره لجوه، ومفيش إحداثيات.
- الدرس التالي بيبني على المشروع ده: من دارت لفلاتر (`lesson-02-dart-to-flutter`).

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
