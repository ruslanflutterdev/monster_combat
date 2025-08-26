import 'package:flutter_riverpod/flutter_riverpod.dart';

// заглушка для данных персонажа
class Character {
  final String name;
  final String type;
  int hp;
  int damage;
  int level;
  int ex;

  Character({
    required this.name,
    required this.type,
    this.hp = 100,
    this.damage = 10,
    this.level = 1,
    this.ex = 0,
  });
}


class CharacterRepository {
  Future<List<Character>> getCharacters() async {
    // Здесь должна быть логика получения данных из Drift
    // Пока возвращаем заглушку
    return [
      Character(name: 'Геральт', type: 'Мечник', hp: 120, damage: 15, level: 3, ex: 6),
      Character(name: 'Леголас', type: 'Лучник', hp: 90, damage: 20, level: 4, ex: 2),
    ];
  }

  Future<void> saveCharacter(Character character) async {
    // Здесь должна быть логика сохранения данных в Drift
    print('Сохраняем персонажа: ${character.name}');
  }
}
