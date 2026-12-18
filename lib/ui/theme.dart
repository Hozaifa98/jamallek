import 'package:flutter/material.dart';

/// ألوان التطبيق: وردي بيقود، مش بيملا كل سطح.
@immutable
class Palette extends ThemeExtension<Palette> {
  final Color bg;
  final Color surface;
  final Color card;
  final Color ink;
  final Color muted;
  final Color primary;
  final Color deep;
  final Color line;
  final Color warnBg;
  final Color warnInk;
  final Color softBg;
  final Color softInk;

  const Palette({
    required this.bg,
    required this.surface,
    required this.card,
    required this.ink,
    required this.muted,
    required this.primary,
    required this.deep,
    required this.line,
    required this.warnBg,
    required this.warnInk,
    required this.softBg,
    required this.softInk,
  });

  static const light = Palette(
    bg: Color(0xFFFFFBFD),
    surface: Color(0xFFFDF0F5),
    card: Color(0xFFFFFFFF),
    ink: Color(0xFF8A1E4A),
    muted: Color(0xFF6B4A57),
    primary: Color(0xFFD6336C),
    deep: Color(0xFF8A1E4A),
    line: Color(0xFFF3DCE6),
    warnBg: Color(0xFFFFF4E8),
    warnInk: Color(0xFF7A4512),
    softBg: Color(0xFFFDF0F5),
    softInk: Color(0xFF8A1E4A),
  );

  static const dark = Palette(
    bg: Color(0xFF1E0A14),
    surface: Color(0xFF2A0F1D),
    card: Color(0xFF2A0F1D),
    ink: Color(0xFFF7C6D8),
    muted: Color(0xFFC79AAC),
    primary: Color(0xFFF2558C),
    deep: Color(0xFFF2558C),
    line: Color(0xFF3D1A2B),
    warnBg: Color(0xFF3A2114),
    warnInk: Color(0xFFF3C48F),
    softBg: Color(0xFF33121F),
    softInk: Color(0xFFE58AB4),
  );

  static Palette of(BuildContext context) =>
      Theme.of(context).extension<Palette>() ?? light;

  @override
  Palette copyWith({
    Color? bg,
    Color? surface,
    Color? card,
    Color? ink,
    Color? muted,
    Color? primary,
    Color? deep,
    Color? line,
    Color? warnBg,
    Color? warnInk,
    Color? softBg,
    Color? softInk,
  }) {
    return Palette(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      primary: primary ?? this.primary,
      deep: deep ?? this.deep,
      line: line ?? this.line,
      warnBg: warnBg ?? this.warnBg,
      warnInk: warnInk ?? this.warnInk,
      softBg: softBg ?? this.softBg,
      softInk: softInk ?? this.softInk,
    );
  }

  @override
  Palette lerp(ThemeExtension<Palette>? other, double t) {
    if (other is! Palette) return this;
    return Palette(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      deep: Color.lerp(deep, other.deep, t)!,
      line: Color.lerp(line, other.line, t)!,
      warnBg: Color.lerp(warnBg, other.warnBg, t)!,
      warnInk: Color.lerp(warnInk, other.warnInk, t)!,
      softBg: Color.lerp(softBg, other.softBg, t)!,
      softInk: Color.lerp(softInk, other.softInk, t)!,
    );
  }
}

ThemeData buildTheme(Brightness brightness) {
  final p = brightness == Brightness.dark ? Palette.dark : Palette.light;
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'PlexArabic',
    scaffoldBackgroundColor: p.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: p.primary,
      brightness: brightness,
    ).copyWith(
      primary: p.primary,
      secondary: p.deep,
      surface: p.card,
      onSurface: p.ink,
    ),
  );

  return base.copyWith(
    extensions: [p],
    textTheme: base.textTheme.apply(bodyColor: p.ink, displayColor: p.ink),
    appBarTheme: AppBarTheme(
      backgroundColor: p.bg,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      foregroundColor: p.ink,
      titleTextStyle: TextStyle(
        fontFamily: 'PlexArabic',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: p.ink,
      ),
      iconTheme: IconThemeData(color: p.ink),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: p.card,
      surfaceTintColor: Colors.transparent,
      indicatorColor: p.primary.withValues(alpha: 0.14),
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStateProperty.all(
        TextStyle(
          fontFamily: 'PlexArabic',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: p.ink,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected) ? p.primary : p.muted,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: p.card,
      hintStyle: TextStyle(color: p.muted, fontSize: 15),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: p.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: p.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: p.primary, width: 1.4),
      ),
    ),
    dividerTheme: DividerThemeData(color: p.line, thickness: 1),
  );
}
