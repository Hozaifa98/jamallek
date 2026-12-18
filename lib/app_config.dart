/// كل حاجة بتتغير لما ييجي الاسم واللوجو في مكان واحد هنا.
class AppConfig {
  /// الاسم اللي بيظهر جوه التطبيق.
  static const String appName = 'جمالك';

  /// اسم المتجر / ليبل الأندرويد.
  static const String storeName = 'Jamallek';

  static const String tagline = 'وصفات طبيعية من البيت';

  /// مسار اللوجو جوه assets. سيبيه null لحد ما اللوجو النهائي ييجي،
  /// وبعدها شغّل: tool/rename.sh "جمالك" path/to/logo.png
  static const String? logoAsset = null;

  static const String version = '0.1.0';
}
