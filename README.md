# Asdullah Haider

تطبيق Flutter للبحث عن وصفات الطعام وحفظ المفضلة.

## الميزات
البحث عن أكلة، قراءة طريقة التحضير، الحفظ، تعليمها "تم طبخها"، والحذف.

## التقنيات
- قاعدة البيانات: SQLite (حزمة sqflite)
- API: TheMealDB بمفتاح الاختبار العام `1`: https://www.themealdb.com/api.php
- OOP: `SavedMeal` يرث `Meal` ويعيد تعريف `subtitle`، و`MealDatabase` و`MealApi` يفصلان البيانات عن الواجهة.

## التشغيل (Android / iOS)
على Windows: شغّل المحاكي ثم انقر `setup.bat`. أو يدوياً:
1. `flutter create . --platforms=android,ios`
2. احذف `test/widget_test.dart`.
3. أضف صلاحية `android.permission.INTERNET` في `android/app/src/main/AndroidManifest.xml`.
4. `flutter pub get` ثم `flutter run`
