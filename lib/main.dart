import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_config.dart';
import 'data/repository.dart';
import 'state/app_scope.dart';
import 'state/app_state.dart';
import 'ui/root_shell.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = await Repository.load();
  final state = AppState();
  await state.load();
  runApp(JamallekApp(repo: repo, state: state));
}

class JamallekApp extends StatelessWidget {
  final Repository repo;
  final AppState state;

  const JamallekApp({super.key, required this.repo, required this.state});

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      repo: repo,
      child: AnimatedBuilder(
        animation: state,
        builder: (context, _) => MaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: state.themeMode,
          locale: const Locale('ar', 'EG'),
          supportedLocales: const [Locale('ar', 'EG'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return Directionality(
              textDirection: TextDirection.rtl,
              child: MediaQuery(
                data: media.copyWith(
                  // بنضرب مقاس النظام في مقاس التطبيق بدل ما نستبدله.
                  textScaler: TextScaler.linear(
                      media.textScaler.scale(1.0) * state.fontScale),
                ),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          home: const RootShell(),
        ),
      ),
    );
  }
}
