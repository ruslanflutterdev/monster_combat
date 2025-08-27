import 'dart:math';
import '../../../../core/database/database.dart';
import '../../domain/models/monster.dart';

class GameRepository {
  final AppDatabase _database;

  GameRepository(this._database);

  Future<Character> getCharacter() => _database.getCharacter();

  Future<void> updateCharacter(Character character) =>
      _database.updateCharacter(character);

  Monster generateMonster() {
    final random = Random();
    return Monster(
      name: 'Монстр #${random.nextInt(1000)}',
      hp: 20 + random.nextInt(21),
      damage: 3 + random.nextInt(6),
    );
  }

  String getTypeDisplayName(String type) {
    switch (type) {
      case 'archer':
        return 'Лучник';
      case 'warrior':
        return 'Мечник';
      case 'tank':
        return 'Танк';
      default:
        return type;
    }
  }

  List<String> getAvailableTypes() {
    return ['archer', 'warrior', 'tank'];
  }
  Future<void> deleteAllCharacters() async {
    await _database.delete(_database.characters).go();
  }
}