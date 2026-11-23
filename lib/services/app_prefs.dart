import 'package:shared_preferences/shared_preferences.dart';

// ═══════════════════════════════════════════════
//  تفضيلات عامة للتطبيق
// ═══════════════════════════════════════════════
class AppPrefs {
  static const _kAutoRecite = 'auto_recite';
  static const _kMedinaMushaf = 'use_medina_mushaf';

  // بدء التلاوة تلقائياً مع الحزب (افتراضياً: غير مفعّل)
  static Future<bool> autoRecite() async =>
      (await SharedPreferences.getInstance()).getBool(_kAutoRecite) ?? false;

  static Future<void> setAutoRecite(bool v) async =>
      (await SharedPreferences.getInstance()).setBool(_kAutoRecite, v);

  // نسخة المصحف المعروضة للأحزاب: false = العثماني (افتراضي)، true = مصحف المدينة
  static Future<bool> useMedinaMushaf() async =>
      (await SharedPreferences.getInstance()).getBool(_kMedinaMushaf) ?? false;

  static Future<void> setUseMedinaMushaf(bool v) async =>
      (await SharedPreferences.getInstance()).setBool(_kMedinaMushaf, v);

  // هل اختار المستخدم نسخة المصحف من قبل؟ (لعرض شاشة الاختيار أول مرة فقط)
  static Future<bool> hasChosenMushaf() async =>
      (await SharedPreferences.getInstance()).containsKey(_kMedinaMushaf);
}
