class Monster {
  final String name;
  final int hp;
  final int damage;

  Monster({
    required this.name,
    required this.hp,
    required this.damage,
  });

  Monster copyWith({
    String? name,
    int? hp,
    int? damage,
  }) {
    return Monster(
      name: name ?? this.name,
      hp: hp ?? this.hp,
      damage: damage ?? this.damage,
    );
  }
}