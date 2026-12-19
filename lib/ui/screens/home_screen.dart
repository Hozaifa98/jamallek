import 'package:flutter/material.dart';

import '../../app_config.dart';
import '../../models/category.dart';
import '../../models/recipe.dart';
import '../../state/app_scope.dart';
import '../root_shell.dart';
import '../theme.dart';
import '../widgets/hair_icon.dart';
import '../widgets/recipe_card.dart';
import '../widgets/warnings_box.dart';
import 'category_screen.dart';
import 'recipe_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppConfig.appName,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: p.ink)),
                    const SizedBox(height: 2),
                    Text(AppConfig.tagline,
                        style: TextStyle(fontSize: 12.5, color: p.muted)),
                  ],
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
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [
                for (final category in kCategories)
                  _CategoryTile(
                    category: category,
                    count: repo.countIn(category.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CategoryScreen(category: category),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('كل الوصفات',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: p.ink)),
                Text('${repo.recipes.length} وصفة',
                    style: TextStyle(fontSize: 12.5, color: p.muted)),
              ],
            ),
            const SizedBox(height: 12),
            for (final Recipe recipe in repo.recipes.take(3)) ...[
              RecipeCard(
                recipe: recipe,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => RecipeScreen(recipe: recipe)),
                ),
              ),
              const SizedBox(height: 10),
            ],
            if (repo.recipes.length > 3) ...[
              const SizedBox(height: 2),
              Material(
                color: p.card,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => ShellScope.of(context)?.openAllRecipes(),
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
                        Icon(Icons.expand_more, size: 20, color: p.deep),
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
  switch (category.id) {
    case 'hair':
      return HairIcon(size: 26, color: accent);
    case 'skin':
      return DropIcon(size: 26, color: accent);
    case 'body':
      return BodyIcon(size: 26, color: accent);
    default:
      return Icon(category.icon, color: accent, size: 26);
  }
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
              const Spacer(),
              Text(category.name,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: p.ink)),
              const SizedBox(height: 2),
              Text(category.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: p.muted)),
              const SizedBox(height: 4),
              Text('$count وصفات',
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
