import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../models/recipe.dart';
import '../format.dart';
import '../theme.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  final bool important;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    this.important = false,
  });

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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (important) ...[
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Icon(Icons.star_rounded,
                                size: 15, color: accent),
                          ),
                          const SizedBox(width: 4),
                        ],
                        Expanded(
                          child: Text(
                            recipe.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: p.ink,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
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
                        Flexible(
                          child: Text(minutesLabel(recipe.minutes),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  TextStyle(fontSize: 12, color: p.muted)),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.repeat, size: 14, color: p.muted),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            recipe.frequency ?? timesPerWeekLabel(recipe.timesPerWeek),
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
