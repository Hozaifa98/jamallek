const List<String> _arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

/// بيحوّل الأرقام لأرقام عربية (١٢٣) عشان الكلام يبقى زي ما بنكتب.
String arNum(Object value) {
  final text = value.toString();
  final buffer = StringBuffer();
  for (final ch in text.split('')) {
    final digit = int.tryParse(ch);
    buffer.write(digit == null ? ch : _arabicDigits[digit]);
  }
  return buffer.toString();
}

/// عدّ الوصفات بالعربي الصح: واحدة، وصفتين، وصفات، وصفة.
String recipeCountLabel(int count) {
  if (count == 1) return 'وصفة واحدة';
  if (count == 2) return 'وصفتين';
  if (count >= 3 && count <= 10) return '${arNum(count)} وصفات';
  return '${arNum(count)} وصفة';
}

String _hoursWord(int hours) {
  if (hours == 1) return 'ساعة';
  if (hours == 2) return 'ساعتين';
  return '${arNum(hours)} ساعات';
}

/// مفردات ومثنيات وجموع المكونات، عشان «٢ كوب» تطلع «كوبين».
const Map<String, List<String>> _unitForms = {
  'كوب': ['كوب واحد', 'كوبين', 'أكواب'],
  'معلقة كبيرة': ['معلقة كبيرة واحدة', 'معلقتين كبار', 'ملاعق كبيرة'],
  'معلقة صغيرة': ['معلقة صغيرة واحدة', 'معلقتين صغيرتين', 'ملاعق صغيرة'],
  'فص': ['فص واحد', 'فصين', 'فصوص'],
  'نقط': ['نقطة واحدة', 'نقطتين', 'نقط'],
  'حبة': ['حبة واحدة', 'حبتين', 'حبات'],
  'بيضة': ['بيضة واحدة', 'بيضتين', 'بيضات'],
  'عود': ['عود واحد', 'عودين', 'عيدان'],
  'برتقالة': ['برتقالة واحدة', 'برتقالتين', 'برتقالات'],
  'ليمونة': ['ليمونة واحدة', 'ليمونتين', 'ليمونات'],
};

/// بيكتب كمية المكوّن بالعربي الصح: كوب واحد، كوبين، ٣ أكواب.
String ingredientLabel(String quantity, String unit) {
  final forms = _unitForms[unit];
  final q = quantity.trim();
  if (forms == null || q.contains('/')) return '$q $unit';
  final n = int.tryParse(arToInt(q));
  if (n == null) return '$q $unit';
  if (n == 1) return forms[0];
  if (n == 2) return forms[1];
  return '${arNum(n)} ${forms[2]}';
}

/// بيقرا الأرقام العربية ويرجّعها إنجليزي عشان الحساب.
String arToInt(String text) {
  final buffer = StringBuffer();
  for (final ch in text.split('')) {
    final i = _arabicDigits.indexOf(ch);
    buffer.write(i == -1 ? ch : '$i');
  }
  return buffer.toString();
}

String minutesLabel(int minutes) {
  if (minutes < 60) return '${arNum(minutes)} دقيقة';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (rest == 0) return _hoursWord(hours);
  return '${_hoursWord(hours)} و${arNum(rest)} دقيقة';
}

String timesPerWeekLabel(int times) {
  if (times == 1) return 'مرة في الأسبوع';
  if (times == 2) return 'مرتين في الأسبوع';
  return '${arNum(times)} مرات في الأسبوع';
}
