import 'package:Ads_app/core/translation/translation_service.dart';

class AppFormatters {
  AppFormatters._();

  /// تنسيق السعر بدون .0 زائدة ومع فواصل الآلاف عند الحاجة
  static String price(double? value, String? currency, {bool withSymbol = false}) {
    if (value == null) return '';
    final isWhole = value == value.roundToDouble();
    final numberText = isWhole
        ? value.toInt().toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (m) => '${m[1]},',
          )
        : value.toString();

    if (withSymbol) {
      final symbol =
          (currency == null || currency.isEmpty || currency == 'USD')
              ? '\$'
              : '$currency ';
      return '$symbol$numberText';
    }
    return '$numberText ${currency ?? ''}'.trim();
  }

  /// تنسيق الأعداد الكبيرة مثل 2.4k أو 1.2M
  static String compactCount(int count) {
    if (count >= 1000000) {
      final value = count / 1000000;
      return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}M';
    }
    if (count >= 1000) {
      final value = count / 1000;
      return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}k';
    }
    return count.toString();
  }

  /// تنسيق الوقت النسبي مثل اليوم / منذ يوم / منذ 4 أيام
  static String timeAgo(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return '';
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) return '';
    final diffDays = DateTime.now().difference(parsed).inDays;
    if (diffDays <= 0) return translation('time_ago_today');
    if (diffDays == 1) return translation('time_ago_day');
    return '${translation('time_ago_days_prefix')}$diffDays${translation('time_ago_days_suffix')}';
  }

  static String yearFromIso(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return '';
    final parsed = DateTime.tryParse(isoDate);
    return parsed?.year.toString() ?? '';
  }
}
