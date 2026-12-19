import 'package:flutter/material.dart';

import '../../logic/search.dart';
import '../../models/ingredient.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/recipe_card.dart';
import 'recipe_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _run(String value) => setState(() => _query = value);

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);
    final search = RecipeSearch(repo);
    final hits = search.search(_query);
    final matched = search.matchIngredients(_query);
    final hasQuery = _query.trim().isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          children: [
            Text('عندك إيه في البيت؟',
                style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: p.ink)),
            const SizedBox(height: 4),
            Text('اكتبي المكونات اللي عندك، وهنقولك تعملي بيها إيه.',
                style: TextStyle(fontSize: 13, color: p.muted, height: 1.6)),
            const SizedBox(height: 14),
            TextField(
              controller: _controller,
              onChanged: _run,
              textInputAction: TextInputAction.search,
              style: TextStyle(color: p.ink),
              decoration: InputDecoration(
                hintText: 'عسل، ليمون، شوفان...',
                prefixIcon: Icon(Icons.search, color: p.muted),
                suffixIcon: hasQuery
                    ? IconButton(
                        icon: Icon(Icons.close, size: 18, color: p.muted),
                        onPressed: () {
                          _controller.clear();
                          _run('');
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            if (!hasQuery) ...[
              Text('مكونات بتتكرر في الوصفات',
                  style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: p.ink)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final Ingredient ing in repo.popularIngredients.take(12))
                    _Chip(
                      label: ing.name,
                      onTap: () {
                        _controller.value = TextEditingValue(
                          text: ing.name,
                          selection: TextSelection.collapsed(
                              offset: ing.name.length),
                        );
                        _run(ing.name);
                      },
                    ),
                ],
              ),
            ] else ...[
              if (matched.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final ing in matched)
                      _Chip(label: ing.name, selected: true),
                  ],
                ),
                const SizedBox(height: 14),
              ],
              Text(
                hits.isEmpty ? 'مفيش وصفة بالمكونات دي' : recipeCountLabel(hits.length),
                style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: p.ink),
              ),
              const SizedBox(height: 12),
              if (hits.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: p.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.line),
                  ),
                  child: Text(
                    'جربي كلمة تانية، أو اكتبي مكوّن واحد بس زي «عسل» أو «شوفان».',
                    style:
                        TextStyle(fontSize: 13, color: p.muted, height: 1.7),
                  ),
                ),
              for (final hit in hits) ...[
                RecipeCard(
                  recipe: hit.recipe,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => RecipeScreen(recipe: hit.recipe)),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const _Chip({required this.label, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Material(
      color: selected ? p.primary.withValues(alpha: 0.12) : p.card,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: selected ? p.primary : p.line),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: selected ? p.deep : p.ink,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
