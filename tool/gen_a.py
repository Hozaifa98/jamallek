import os
os.chdir('/home/sandbox/proj/wasfaty')

FILES = {}

FILES['lib/data/repository.dart'] = r'''import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/ingredient.dart';
import '../models/recipe.dart';

/// كل محتوى التطبيق بيتحمّل من ملفين JSON جوه assets/data.
/// عشان تغيّر المحتوى، مش محتاج تلمس الكود.
class Repository {
  final List<Recipe> recipes;
  final IngredientDictionary dictionary;
  final String safety;

  const Repository({
    required this.recipes,
    required this.dictionary,
    required this.safety,
  });

  static Future<Repository> load() async {
    final recipesRaw = await rootBundle.loadString('assets/data/recipes.json');
    final ingredientsRaw =
        await rootBundle.loadString('assets/data/ingredients.json');

    final recipesJson = jsonDecode(recipesRaw) as Map<String, dynamic>;
    final ingredientsJson = jsonDecode(ingredientsRaw) as Map<String, dynamic>;

    return Repository(
      recipes: (recipesJson['recipes'] as List)
          .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
          .toList(),
      dictionary: IngredientDictionary.fromJson(ingredientsJson),
      safety: recipesJson['safety'] as String? ?? '',
    );
  }

  Recipe? byId(String id) {
    for (final r in recipes) {
      if (r.id == id) return r;
    }
    return null;
  }

  List<Recipe> inCategory(String categoryId) =>
      recipes.where((r) => r.categoryId == categoryId).toList();

  int countIn(String categoryId) =>
      recipes.where((r) => r.categoryId == categoryId).length;

  /// المكونات اللي بتتكرر في الوصفات، للاقتراحات في شاشة البحث.
  List<Ingredient> get popularIngredients {
    final counts = <String, int>{};
    for (final r in recipes) {
      for (final id in r.ingredientIds) {
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted
        .map((e) => dictionary.byId(e.key))
        .whereType<Ingredient>()
        .toList();
  }
}
'''

FILES['lib/logic/search.dart'] = r'''import '../data/repository.dart';
import '../models/ingredient.dart';
import '../models/recipe.dart';

class SearchHit {
  final Recipe recipe;
  final List<Ingredient> matched;

  const SearchHit({required this.recipe, required this.matched});
}

/// بحث بالمكونات: تكتب «عسل ليمون» فيطلع الوصفات اللي فيها الاتنين،
/// وبعدها اللي فيها واحد منهم. ولو مفيش مكون معروف، بيدور في العنوان والخطوات.
///
/// الفكرة متأخدة من محرك البحث في morphcook-refined (رخصة MIT)،
/// متبسّطة على قاموس المكونات بتاعنا.
class RecipeSearch {
  final Repository repo;

  RecipeSearch(this.repo);

  static const _diacritics = r'[\u064B-\u0652\u0670\u0640]';

  static const Set<String> _stopWords = {
    'و', 'او', 'أو', 'مع', 'في', 'من', 'على', 'علي', 'عندي', 'عندى', 'عند',
    'فيه', 'فيها', 'عايزة', 'عايزه', 'عاوز', 'ايه', 'ال',
  };

  /// توحيد الحروف عشان «أرز» و«ارز» و«رز» يلاقوا بعض.
  static String normalize(String input) {
    var t = input.replaceAll(RegExp(_diacritics), '');
    t = t
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ئ', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ة', 'ه');
    return t.toLowerCase().trim();
  }

  static List<String> tokenize(String input) {
    final cleaned =
        input.replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
    return cleaned
        .split(RegExp(r'\s+'))
        .map(normalize)
        .where((t) => t.length > 1 && !_stopWords.contains(t))
        .toList();
  }

  static bool _tokenHitsIngredient(String token, Ingredient ing) {
    final names = <String>[ing.name, ...ing.aliases].map(normalize);
    for (final n in names) {
      if (n == token) return true;
      if (token.length >= 3 && n.contains(token)) return true;
      if (n.length >= 3 && token.contains(n)) return true;
    }
    return false;
  }

  /// المكونات اللي في نص البحث.
  List<Ingredient> matchIngredients(String query) {
    final tokens = tokenize(query);
    if (tokens.isEmpty) return const [];
    final found = <Ingredient>[];
    for (final ing in repo.dictionary.all) {
      if (tokens.any((t) => _tokenHitsIngredient(t, ing))) {
        found.add(ing);
      }
    }
    return found;
  }

  List<SearchHit> search(String query) {
    final tokens = tokenize(query);
    if (tokens.isEmpty) return const [];

    final matched = matchIngredients(query);
    final matchedIds = matched.map((i) => i.id).toSet();

    final hits = <SearchHit>[];
    for (final recipe in repo.recipes) {
      final inRecipe = recipe.ingredientIds.where(matchedIds.contains).toList();
      final matchedHere = matched.where((i) => inRecipe.contains(i.id)).toList();

      final haystack = normalize([
        recipe.title,
        recipe.hook,
        ...recipe.steps,
        ...recipe.ingredients.map((i) => repo.dictionary.nameOf(i.id)),
      ].join(' '));
      final textScore = tokens.where(haystack.contains).length;

      if (matchedHere.isNotEmpty || textScore > 0) {
        hits.add(SearchHit(recipe: recipe, matched: matchedHere));
      }
    }

    hits.sort((a, b) {
      final aAll = matched.isNotEmpty && a.matched.length == matched.length;
      final bAll = matched.isNotEmpty && b.matched.length == matched.length;
      if (aAll != bAll) return aAll ? -1 : 1;
      if (a.matched.length != b.matched.length) {
        return b.matched.length.compareTo(a.matched.length);
      }
      return a.recipe.title.compareTo(b.recipe.title);
    });

    return hits;
  }
}
'''

FILES['lib/ui/widgets/recipe_card.dart'] = r'''import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../models/recipe.dart';
import '../format.dart';
import '../theme.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;

  const RecipeCard({super.key, required this.recipe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final category = categoryById(recipe.categoryId);
    final accent = category?.accent(Theme.of(context).brightness) ?? p.primary;

    return Material(
      color: p.card,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: p.line),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(category?.icon ?? Icons.spa_outlined,
                    color: accent, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: p.ink,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      recipe.hook,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 13, color: p.muted, height: 1.5),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 14, color: p.muted),
                        const SizedBox(width: 4),
                        Text(minutesLabel(recipe.minutes),
                            style: TextStyle(fontSize: 12, color: p.muted)),
                        const SizedBox(width: 12),
                        Icon(Icons.repeat, size: 14, color: p.muted),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            timesPerWeekLabel(recipe.timesPerWeek),
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: p.muted),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
'''

FILES['lib/ui/widgets/warnings_box.dart'] = r'''import 'package:flutter/material.dart';

import '../theme.dart';

/// صندوق التحذيرات: مش اختياري في أي وصفة فيها حاجة بتحرق أو بتهيّج.
class WarningsBox extends StatelessWidget {
  final List<String> warnings;

  const WarningsBox({super.key, required this.warnings});

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();
    final p = Palette.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.warnBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.warnInk.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, size: 20, color: p.warnInk),
              const SizedBox(width: 6),
              Text('خدي بالك',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: p.warnInk)),
            ],
          ),
          const SizedBox(height: 8),
          ...warnings.map(
            (w) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, left: 8),
                    child: SizedBox(
                      width: 5,
                      height: 5,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                            color: p.warnInk, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(w,
                        style: TextStyle(
                            fontSize: 13.5, color: p.warnInk, height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SafetyNote extends StatelessWidget {
  final String text;

  const SafetyNote({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: p.softBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 16, color: p.softInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    fontSize: 12.5, color: p.softInk, height: 1.6)),
          ),
        ],
      ),
    );
  }
}
'''

FILES['lib/ui/root_shell.dart'] = r'''import 'package:flutter/material.dart';

import 'screens/favourites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'theme.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    SearchScreen(),
    FavouritesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: Container(
        decoration:
            BoxDecoration(border: Border(top: BorderSide(color: p.line))),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.search),
                selectedIcon: Icon(Icons.search),
                label: 'بحث'),
            NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'المفضلة'),
            NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'إعدادات'),
          ],
        ),
      ),
    );
  }
}
'''

FILES['lib/main.dart'] = r'''import 'package:flutter/material.dart';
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
          themeMode: ThemeMode.system,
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
                  textScaler: TextScaler.linear(state.fontScale),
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
'''

for path, content in FILES.items():
    os.makedirs(os.path.dirname(path), exist_ok=True)
    open(path, 'w', encoding='utf-8').write(content)
    print('wrote', path, len(content))
