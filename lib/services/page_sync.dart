// ══════════════════════════════════════════════════════════════
//  مزامنة الصفحة مع التلاوة — للمصحف العثماني فقط (صفحة لكل ثمن).
//  مصحف المدينة غير مشمول: عدد صفحاته للحزب يختلف (7..15) ولا يطابق الأثمان.
//
//  الأوقات بالثواني للصفحات 2 فما بعد؛ الصفحة 1 تبدأ دائماً من الصفر.
// ══════════════════════════════════════════════════════════════
class PageSync {
  /// أقصر صفحة حقيقية تتجاوز 40 ثانية؛ فارق أقلّ يعني وقتاً مكرَّراً أو خاطئاً.
  static const int _minPageSeconds = 40;

  /// الحزبان 1 و60 أطول من 8 صفحات، والمحفوظ يغطّي الصفحات 2..8 فقط.
  /// أوقات تقديرية لبقية الصفحات (محسوبة من طول النص ومدّة التلاوة).
  static const Map<int, List<int>> _extraPages = {
    1: [993, 1152],
    60: [1121, 1216, 1323],
  };

  /// بديل للصفوف المعطوبة في hizb_page_times (أوقات مكرَّرة).
  /// يُهمَل تلقائياً بمجرّد حفظ أوقات سليمة من شاشة الضبط.
  static const Map<int, List<int>> _repaired = {
    31: [183, 344, 516, 671, 876, 1081, 1271],
    42: [191, 389, 571, 709, 897, 1053, 1217],
  };

  static bool isValid(List<int> times) {
    var prev = 0;
    for (final t in times) {
      if (t - prev < _minPageSeconds) return false;
      prev = t;
    }
    return times.isNotEmpty;
  }

  /// يُرجع أوقاتاً صالحة للمزامنة، أو قائمة فارغة إن تعذّر ذلك.
  static List<int> normalize(int track, List<int> raw) {
    final times = isValid(raw) ? raw : (raw.isEmpty ? raw : _repaired[track]);
    if (times == null || times.isEmpty) return const [];
    final extra = _extraPages[track];
    if (extra == null || times.length != 7 || extra.first <= times.last) {
      return times;
    }
    return [...times, ...extra];
  }

  /// وقت بداية الصفحة، أو null إن كان غير معروف.
  static int? startOf(List<int> times, int page) {
    if (page <= 1) return 0;
    final i = page - 2;
    return i < times.length ? times[i] : null;
  }

  /// الصفحة التي تُتلى عند هذا الموضع.
  static int pageAt(List<int> times, double seconds) {
    var page = 1;
    while (page - 1 < times.length && seconds >= times[page - 1]) {
      page++;
    }
    return page;
  }

  /// صفحة بداية الثمن في المصحف العثماني.
  static int othmaniPageOfThumn(int hizb, int thumn) {
    // الحزب 1: الفاتحة وأول البقرة في صفحتين إضافيتين قبل بقية الثمن الأول.
    if (hizb == 1) return thumn <= 1 ? 1 : thumn + 2;
    if (hizb == 60) return const [1, 2, 3, 4, 5, 7, 8, 10][thumn - 1];
    return thumn;
  }
}
