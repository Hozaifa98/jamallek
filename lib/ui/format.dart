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

String minutesLabel(int minutes) {
  if (minutes < 60) return '${arNum(minutes)} دقيقة';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (rest == 0) {
    return hours == 1 ? 'ساعة' : hours == 2 ? 'ساعتين' : '${arNum(hours)} ساعات';
  }
  return '${arNum(hours)} ساعة و${arNum(rest)} دقيقة';
}

String timesPerWeekLabel(int times) {
  if (times == 1) return 'مرة في الأسبوع';
  if (times == 2) return 'مرتين في الأسبوع';
  return '${arNum(times)} مرات في الأسبوع';
}
