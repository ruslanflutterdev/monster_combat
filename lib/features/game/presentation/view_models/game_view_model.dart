import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/database.dart';
import '../../../../main.dart';
import '../../data/repositories/game_repository.dart';
import '../../domain/models/monster.dart';

enum BattleResult { inProgress, playerWon, playerLost }

class GameState {
  final Character hero;
  final Monster? monster;
  final BattleResult battleResult;
  final List<String> battleLog;

  GameState({
    required this.hero,
    this.monster,
    this.battleResult = BattleResult.inProgress,
    this.battleLog = const [],
  });

  GameState copyWith({
    Character? hero,
    Monster? monster,
    BattleResult? battleResult,
    List<String>? battleLog,
  }) {
    return GameState(
      hero: hero ?? this.hero,
      monster: monster ?? this.monster,
      battleResult: battleResult ?? this.battleResult,
      battleLog: battleLog ?? this.battleLog,
    );
  }
}

class GameViewModel extends StateNotifier<GameState> {
  final GameRepository _repository;

  GameViewModel(this._repository, Character initialHero)
      : super(GameState(hero: initialHero));

  Future<void> loadCharacter() async {
    final hero = await _repository.getCharacter();
    state = state.copyWith(hero: hero);
  }

  Future<void> startBattle() async {
    final monster = _repository.generateMonster();
    state = state.copyWith(
      monster: monster,
      battleResult: BattleResult.inProgress,
      battleLog: ['Бой начался!'],
    );
  }

  Future<void> attack() async {
    if (state.monster == null || state.battleResult != BattleResult.inProgress) {
      return;
    }

    var hero = state.hero;
    var monster = state.monster!;
    final newBattleLog = List<String>.from(state.battleLog);

    final playerDamage = hero.damage;
    final newMonsterHp = monster.hp - playerDamage;
    newBattleLog.add('${hero.name} наносит $playerDamage урона монстру!');

    if (newMonsterHp <= 0) {
      hero = hero.copyWith(ex: hero.ex + 2);
      await _repository.updateCharacter(hero);
      state = state.copyWith(
        hero: hero,
        monster: monster.copyWith(hp: 0),
        battleResult: BattleResult.playerWon,
        battleLog: newBattleLog..add('Монстр побежден! +2 EX'),
      );
      return;
    }

    monster = monster.copyWith(hp: newMonsterHp);

    final monsterDamage = monster.damage;
    final newHeroHp = hero.hp - monsterDamage;
    newBattleLog.add('Монстр наносит $monsterDamage урона!');

    if (newHeroHp <= 0) {
      hero = hero.copyWith(
        hp: 0,
        ex: hero.ex + 1,
      );
      await _repository.updateCharacter(hero);
      state = state.copyWith(
        hero: hero,
        monster: monster,
        battleResult: BattleResult.playerLost,
        battleLog: newBattleLog..add('Поражение! +1 EX'),
      );
      return;
    }

    hero = hero.copyWith(hp: newHeroHp);
    await _repository.updateCharacter(hero);

    state = state.copyWith(
      hero: hero,
      monster: monster,
      battleLog: newBattleLog,
    );
  }

  Future<void> levelUpDamage() async {
    if (state.hero.ex < 4) return;

    final hero = state.hero.copyWith(
      damage: state.hero.damage + 2,
      ex: state.hero.ex - 4,
      level: state.hero.level + 1,
    );

    await _repository.updateCharacter(hero);
    state = state.copyWith(hero: hero);
  }
// метод для увеличения урона

  Future<void> levelUpHP() async {
    if (state.hero.ex < 4) return;

    final hero = state.hero.copyWith(
      maxHp: state.hero.maxHp + 5,
      hp: state.hero.maxHp + 5,
      ex: state.hero.ex - 4,
      level: state.hero.level + 1,
    );

    await _repository.updateCharacter(hero);
    state = state.copyWith(hero: hero);
  } // метод для увеличение ХП
  void resetBattle() {
    state = state.copyWith(

      monster: null,
      battleResult: BattleResult.inProgress,
      battleLog: [],
    );
  }// данный метод нужен чтобы дальше продолжить бой после того как монстр побежден. Чтобы новый монтср создался и ХП не восстановилось.
  // нужен для кнопки типа "Следующий монстр или продолжить бой"
  Future<void> finishBattle() async {
    final hero = state.hero.copyWith(hp: state.hero.maxHp);
    await _repository.updateCharacter(hero);
    state = state.copyWith(
      hero: hero,
      monster: null,
      battleResult: BattleResult.inProgress,
      battleLog: ['Бой завершён. Здоровье восстановлено!'],
    );
  } // метод для того чтобы удалить монстра и восстановить здоровье, нужен если мы заканчиваем бой

  Future<void> deleteHero() async {
    final hero = Character(
      id: 1,
      name: 'Герой',
      type: 'warrior',
      hp: 100,
      maxHp: 100,
      damage: 10,
      level: 1,
      ex: 0,
    );
    await _repository.updateCharacter(hero); // если нужно удалить/сбросить в БД
    state = GameState(hero: hero); // сброс состояния героя
  }
}

final gameViewModelProvider = StateNotifierProvider<GameViewModel, GameState>(
      (ref) {
    final repository = ref.watch(gameRepositoryProvider);
    final initialHero = Character(
      id: 1,
      name: 'Герой',
      type: 'warrior',
      hp: 100,
      maxHp: 100,
      damage: 10,
      level: 1,
      ex: 0,

    );
    return GameViewModel(repository, initialHero);
  },
);// если герой не выбран чтобы был базовые парамертры
