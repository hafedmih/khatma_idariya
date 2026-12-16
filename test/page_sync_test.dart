import 'package:flutter_test/flutter_test.dart';
import 'package:khatma_idariya/services/page_sync.dart';

void main() {
  const hizb2 = [202, 393, 547, 694, 867, 1050, 1235];

  test('حزب عادي: كل صفحة تبدأ عند وقتها', () {
    final t = PageSync.normalize(2, hizb2);
    expect(t, hizb2);
    expect(PageSync.pageAt(t, 0), 1);
    expect(PageSync.pageAt(t, 201.9), 1);
    for (var p = 1; p <= 8; p++) {
      expect(PageSync.pageAt(t, PageSync.startOf(t, p)!.toDouble()), p);
    }
    expect(PageSync.pageAt(t, 5000), 8);
    expect(PageSync.startOf(t, 9), isNull);
  });

  test('الحزبان 1 و60: تُغطّى الصفحات الزائدة عن 8', () {
    final h1 = PageSync.normalize(1, [44, 94, 247, 429, 615, 745, 883]);
    final h60 = PageSync.normalize(60, [147, 342, 498, 637, 729, 850, 1017]);
    expect(h1.length + 1, 10);
    expect(h60.length + 1, 11);
    expect(PageSync.isValid(h1) && PageSync.isValid(h60), isTrue);
  });

  test('أوقات معطوبة تُستبدل، والسليمة تُحترم', () {
    final bad = PageSync.normalize(31, [182, 183, 343, 344, 516, 516, 671]);
    expect(bad.length, 7);
    expect(PageSync.isValid(bad), isTrue);
    expect(PageSync.normalize(31, hizb2), hizb2);
    expect(PageSync.normalize(5, [10, 10]), isEmpty);
    expect(PageSync.normalize(5, []), isEmpty);
  });
}
