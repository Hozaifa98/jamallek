import '../data/repository.dart';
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
