class GameHero {
  final int id;
  final String name;
  final String type;
  final int hp;
  final int maxHp;
  final int damage;
  final int level;
  final int ex;

  GameHero({
    required this.id,
    required this.name,
    required this.type,
    required this.hp,
    required this.maxHp,
    required this.damage,
    required this.level,
    required this.ex,
  });

  GameHero copyWith({
    int? id,
    String? name,
    String? type,
    int? hp,
    int? maxHp,
    int? damage,
    int? level,
    int? ex,
  }) {
    return GameHero(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      hp: hp ?? this.hp,
      maxHp: maxHp ?? this.maxHp,
      damage: damage ?? this.damage,
      level: level ?? this.level,
      ex: ex ?? this.ex,
    );
  }
}