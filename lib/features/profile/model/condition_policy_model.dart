class TermModule {
  final String module;
  final String shortDescription;
  final List<Condition> conditions;
  final String lastDescription;

  TermModule({
    required this.module,
    required this.shortDescription,
    required this.conditions,
    required this.lastDescription,
  });

  factory TermModule.fromJson(Map<String, dynamic> json) {
    return TermModule(
      module: json['module'],
      shortDescription: json['short_description'],
      lastDescription: json['last_description'],
      conditions: (json['conditions'] as List)
          .map((e) => Condition.fromJson(e))
          .toList(),
    );
  }
}

class Condition {
  final int id;
  final String title;
  final String description;

  Condition({
    required this.id,
    required this.title,
    required this.description,
  });

  factory Condition.fromJson(Map<String, dynamic> json) {
    return Condition(
      id: json['id'],
      title: json['title'],
      description: json['description'],
    );
  }
}
