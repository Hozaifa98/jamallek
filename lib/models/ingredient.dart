/// قاموس المكونات: كل مكوّن له id واسم عربي ومرادفات للبحث،
/// ومجموعة (زيوت، ألبان، حبوب...) للعرض والتجميع.
class Ingredient {
  final String id;
  final String name;
  final String groupId;
  final List<String> aliases;

  const Ingredient({
    required this.id,
    required this.name,
    required this.groupId,
    this.aliases = const [],
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) => Ingredient(
        id: json['id'] as String,
        name: json['name'] as String,
        groupId: json['group'] as String? ?? 'basics',
        aliases: (json['aliases'] as List?)?.cast<String>() ?? const [],
      );
}

class IngredientGroup {
  final String id;
  final String name;

  const IngredientGroup({required this.id, required this.name});

  factory IngredientGroup.fromJson(Map<String, dynamic> json) =>
      IngredientGroup(id: json['id'] as String, name: json['name'] as String);
}

class IngredientDictionary {
  final List<Ingredient> all;
  final List<IngredientGroup> groups;
  final Map<String, Ingredient> _byId;
  final Map<String, IngredientGroup> _groupById;

  IngredientDictionary({required this.all, required this.groups})
      : _byId = {for (final i in all) i.id: i},
        _groupById = {for (final g in groups) g.id: g};

  factory IngredientDictionary.fromJson(Map<String, dynamic> json) =>
      IngredientDictionary(
        all: (json['ingredients'] as List)
            .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
            .toList(),
        groups: (json['groups'] as List)
            .map((e) => IngredientGroup.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Ingredient? byId(String id) => _byId[id];

  String nameOf(String id) => _byId[id]?.name ?? id;

  String groupNameOf(String id) => _groupById[_byId[id]?.groupId]?.name ?? '';

  List<Ingredient> inGroup(String groupId) =>
      all.where((i) => i.groupId == groupId).toList();
}
