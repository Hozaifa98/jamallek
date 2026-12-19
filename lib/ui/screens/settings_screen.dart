import 'package:flutter/material.dart';

import '../../app_config.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import 'about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.stateOf(context);
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);

    final themes = <(ThemeMode, String)>[
      (ThemeMode.light, 'فاتح'),
      (ThemeMode.dark, 'غامق'),
      (ThemeMode.system, 'حسب التليفون'),
    ];

    final sizes = <(String, double)>[
      ('صغير', 0.9),
      ('عادي', 1.0),
      ('كبير', 1.15),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          children: [
            Text('إعدادات',
                style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: p.ink)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: p.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('شكل التطبيق',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: p.ink)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final theme in themes) ...[
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Material(
                              color: state.themeMode == theme.$1
                                  ? p.primary.withValues(alpha: 0.12)
                                  : p.bg,
                              borderRadius: BorderRadius.circular(12),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => state.setThemeMode(theme.$1),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: state.themeMode == theme.$1
                                          ? p.primary
                                          : p.line,
                                    ),
                                  ),
                                  child: Text(
                                    theme.$2,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: state.themeMode == theme.$1
                                          ? p.deep
                                          : p.ink,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: p.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('حجم الخط',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: p.ink)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final size in sizes) ...[
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Material(
                              color: state.fontScale == size.$2
                                  ? p.primary.withValues(alpha: 0.12)
                                  : p.bg,
                              borderRadius: BorderRadius.circular(12),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () => state.setFontScale(size.$2),
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: state.fontScale == size.$2
                                          ? p.primary
                                          : p.line,
                                    ),
                                  ),
                                  child: Text(
                                    size.$1,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: state.fontScale == size.$2
                                          ? p.deep
                                          : p.ink,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: p.line),
              ),
              child: ListTile(
                leading: Icon(Icons.info_outline, color: p.primary),
                title: Text('عن التطبيق والتراخيص',
                    style: TextStyle(fontSize: 14.5, color: p.ink)),
                trailing: Icon(Icons.chevron_left, color: p.muted),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                '${AppConfig.appName} — نسخة ${arNum(AppConfig.version)}'
                '\n${repo.recipes.length} وصفة',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: p.muted, height: 1.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
