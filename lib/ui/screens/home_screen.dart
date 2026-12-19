import 'package:flutter/material.dart';

import '../../app_config.dart';
import '../../models/category.dart';
import '../../models/recipe.dart';
import '../../state/app_scope.dart';
import '../root_shell.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/recipe_card.dart';
import '../widgets/warnings_box.dart';
import 'category_screen.dart';
import 'recipe_screen.dart';

/// الوصفات العشرة الثابتة في «أهم الوصفات»، بالترتيب المعتمد.
const List<String> kImportantRecipeIds = <String>[
  'skin-clay-mask',
  'skin-oats-milk',
  'skin-yogurt-turmeric',
  'body-sugar-scrub',
  'hair-egg-yolk',
  'hair-banana',
  'body-hand-oat-mask',
  'body-coffee-scrub',
  'skin-honey-lips',
  'home-drain-fizz',
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showAllImportant = false;

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);
    final important = <Recipe>[
      for (final String id in kImportantRecipeIds)
        ...repo.recipes.where((Recipe r) => r.id == id).take(1),
    ];
    final shown = _showAllImportant ? important : important.take(5).toList();

    Widget _tile(Category category) => _CategoryTile(
          category: category,
          count: repo.countIn(category.id),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => CategoryScreen(category: category),
            ),
          ),
        );

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Row(
              children: [
                if (AppConfig.logoAsset == null)
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: p.line),
                    ),
                    child: Icon(Icons.local_florist_outlined,
                        color: p.primary, size: 24),
                  )
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      AppConfig.logoAsset!,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                const SizedBox(width: 12),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppConfig.appName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: p.ink)),
                      const SizedBox(height: 2),
                      Text(AppConfig.tagline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12.5, color: p.muted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('اختاري قسمك',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: p.ink)),
            const SizedBox(height: 12),
            for (var i = 0; i < kCategories.length; i += 2) ...[
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _tile(kCategories[i])),
                    const SizedBox(width: 12),
                    if (i + 1 < kCategories.length)
                      Expanded(child: _tile(kCategories[i + 1]))
                    else
                      const Spacer(),
                  ],
                ),
              ),
              if (i + 2 < kCategories.length) const SizedBox(height: 12),
            ],
            const SizedBox(height: 24),
            InkWell(
              onTap: () => ShellScope.of(context)?.openAllRecipes(),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text('أهم الوصفات',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: p.ink)),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(recipeCountLabel(important.length),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: p.muted)),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_left, size: 18, color: p.muted),
              ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (final Recipe recipe in shown) ...[
              RecipeCard(
                recipe: recipe,
                important: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => RecipeScreen(recipe: recipe)),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (important.length > 5) ...[
              const SizedBox(height: 2),
              Material(
                color: p.card,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () =>
                      setState(() => _showAllImportant = !_showAllImportant),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: p.line),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                            _showAllImportant
                                ? Icons.expand_less
                                : Icons.expand_more,
                            size: 20,
                            color: p.deep),
                        const SizedBox(width: 6),
                        Text('للمزيد',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: p.deep)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            SafetyNote(text: repo.safety),
          ],
        ),
      ),
    );
  }
}

Widget _categoryIcon(Category category, Color accent) {
  return Icon(category.icon, color: accent, size: 44);
}

class _CategoryTile extends StatelessWidget {
  final Category category;
  final int count;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.category,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final accent = category.accent(Theme.of(context).brightness);

    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: p.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _categoryIcon(category, accent),
              const SizedBox(height: 10),
              Text(category.name,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: p.ink)),
              const SizedBox(height: 2),
              Text(category.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: p.muted)),
              const SizedBox(height: 4),
              Text(recipeCountLabel(count),
                  style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: accent)),
            ],
          ),
        ),
      ),
    );
  }
}
