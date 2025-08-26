import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
part 'database.g.dart';

class Characters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  IntColumn get hp => integer()();
  IntColumn get maxHp => integer()();
  IntColumn get damage => integer()();
  IntColumn get level => integer()();
  IntColumn get ex => integer()();

}

@DriftDatabase(tables: [Characters])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<Character> getCharacter() async {
    try {
      final charactersList = await select(characters).get();
      if (charactersList.isEmpty) {
        return await _createInitialCharacter();
      }
      final characterData = charactersList.first;
      return Character(
        id: characterData.id,
        name: characterData.name,
        type: characterData.type,
        hp: characterData.hp,
        maxHp: characterData.maxHp,
        damage: characterData.damage,
        level: characterData.level,
        ex: characterData.ex,
      );
    } catch (e) {
      return await _createInitialCharacter();
    }
  }

  Future<Character> _createInitialCharacter() async {
    final companion = CharactersCompanion(
      name: Value('Герой'),
      type: Value('warrior'),
      hp: Value(100),
      maxHp: Value(100),
      damage: Value(10),
      level: Value(1),
      ex: Value(0),
    );

    final id = await into(characters).insert(companion);

    return Character(
      id: id,
      name: 'Герой',
      type: 'warrior',
      hp: 100,
      maxHp: 100,
      damage: 10,
      level: 1,
      ex: 0,
    );
  }

  Future<void> updateCharacter(Character character) async {
    await (update(characters)..where((tbl) => tbl.id.equals(character.id))).write(
      CharactersCompanion(
        name: Value(character.name),
        type: Value(character.type),
        hp: Value(character.hp),
        maxHp: Value(character.maxHp),
        damage: Value(character.damage),
        level: Value(character.level),
        ex: Value(character.ex),
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
