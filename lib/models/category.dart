import 'package:flutter/material.dart';

/// أبواب التطبيق الأربعة.
class Category {
  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final Color lightAccent;
  final Color darkAccent;

  const Category({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.lightAccent,
    required this.darkAccent,
  });

  Color accent(Brightness brightness) =>
      brightness == Brightness.dark ? darkAccent : lightAccent;
}

/// أيقونة سبراي التنظيف من Material Symbols (مش موجودة في Icons الافتراضية).
class AppIcons {
  static const IconData spray =
      IconData(0xE995, fontFamily: 'MaterialSymbolsSpray');
}

const List<Category> kCategories = [
  Category(
    id: 'skin',
    name: 'بشرتك',
    subtitle: 'ماسكات وتنظيف وتفتيح',
    icon: Icons.water_drop_outlined,
    lightAccent: Color(0xFFD6336C),
    darkAccent: Color(0xFFF2558C),
  ),
  Category(
    id: 'hair',
    name: 'شعرك',
    subtitle: 'زيوت وماسكات وتنعيم',
    icon: Icons.face_3_outlined,
    lightAccent: Color(0xFFA8557F),
    darkAccent: Color(0xFFE58AB4),
  ),
  Category(
    id: 'body',
    name: 'جسمك',
    subtitle: 'مقشرات وترطيب ونعومة',
    icon: Icons.self_improvement_outlined,
    lightAccent: Color(0xFFC25C7C),
    darkAccent: Color(0xFFF0A0BC),
  ),
  Category(
    id: 'home',
    name: 'البيت',
    subtitle: 'تنظيف وريحة حلوة',
    icon: AppIcons.spray,
    lightAccent: Color(0xFF8A1E4A),
    darkAccent: Color(0xFFD98CAE),
  ),
];

Category? categoryById(String id) {
  for (final c in kCategories) {
    if (c.id == id) return c;
  }
  return null;
}
