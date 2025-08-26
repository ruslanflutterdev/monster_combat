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
      name: 'Монстр #${random.nextInt(1000)}',// Имени монстра нет будет случайное число до 1000
      hp: 20 + random.nextInt(21), // ХП тоже от 20 до 40 рандомно
      damage: 3 + random.nextInt(6), // урон от 3 до 9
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
  }// Класс героев

  List<String> getAvailableTypes() {
    return ['archer', 'warrior', 'tank'];
  }
  Future<void> deleteAllCharacters() async {
    await _database.delete(_database.characters).go();
  }
// удаление героя
}