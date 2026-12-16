# بنية مشروع Ads_app (MVVM)

## الفكرة بجملة
كل شاشة = **View** (بترسم فقط) + **ViewModel** (بتحمل الحالة والمنطق) + **Repository** (بتحكي مع السيرفر).
الـ View ما بتحكي مع السيرفر أبداً، والـ ViewModel ما بتعرف شي عن الويدجتس.

## المجلدات
- `core/` أشياء عامة: `base/` (BaseViewModel)، `services/`، `theme/`، `routing/`، `utils/`، `validators/`، `translation/`
- `data/` كل ما إله علاقة بالسيرفر: `models/` و`repositories/` و`network/`
- `features/<اسم>/` كل ميزة: `xxx_screen.dart` + `xxx_view_model.dart` (+ `widgets/` خاصة فيها)
- `shared/widgets/` ويدجتس مشتركة بين أكتر من ميزة

## مين بيحكي مع مين
View → ViewModel → Repository → ApiService → السيرفر
والخدمات (التنقل، الرسائل، الحوارات، اللغة، الثيم) بتنحقن بالـ constructor من `core/di/startup_bindings.dart`.

## GetX وين مستخدم؟
فقط لإدارة الحالة (`Obx`, `.obs`, `GetxController`) وللـ DI (`Get.put`).
التنقل = go_router عبر `NavigationService`، الرسائل = `FeedbackService`، الحوارات = `DialogService`.

## كيف الثيم بيشتغل
1. `AppPalette/AppThemeColors` بتعرّف ألوان بأسماء لها معنى (surface, textPrimary...) للفاتح وللداكن.
2. `AppTheme` بيبني ThemeData للوضعين وبيسجّل الألوان فيه.
3. `ThemeService` بيحفظ الوضع الحالي وبيبدّله.
4. الشاشة بتقرأ لونها: `context.appColors.surface` فبتتغير لحالها بالوضعين.
لون جديد؟ ضيفه بـ AppThemeColors للوضعين وبس.

## كيف بتضيف ميزة جديدة
1. موديل + endpoint + repository بـ `data/`.
2. مجلد `features/x/` فيه ViewModel (extends BaseViewModel) وScreen.
3. سجّل الـ ViewModel بـ `startup_bindings.dart` والمسار بـ `core/routing/app_router.dart`.
4. أضف دالة تنقل بـ `NavigationService`.
