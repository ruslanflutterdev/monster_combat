import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../character/models/repositories/character_repository.dart';
import '../../../character/viewmodel/providers/selected_character_provider.dart';
import '../../models/models.dart';
import '../battle_state/battle_state.dart';
import '../providers/monster_provider.dart';

class BattleNotifier extends StateNotifier<BattleState> {
  final Ref _ref;

  BattleNotifier(this._ref)
    : super(BattleState(battleLog: [], isBattleOver: false));

  void performAttack(
    Character character,
    Monster monster, {
    required Function(bool) onBattleEnd,
  }) {
    if (state.isBattleOver) return;

    final newMonsterHp = monster.hp - character.damage;
    _ref.read(monsterProvider.notifier).state = Monster(
      name: monster.name,
      hp: newMonsterHp,
      damage: monster.damage,
    );
    state = state.copyWith(
      battleLog: [
        ...state.battleLog,
        '${character.name} ударил ${monster.name} на ${character.damage} урона!',
      ],
    );

    if (newMonsterHp <= 0) {
      final exGained = 2;
      character.ex += exGained;
      state = state.copyWith(isBattleOver: true);
      onBattleEnd(true);
      return;
    }

    final newCharacterHp = character.hp - monster.damage;
    character.hp = newCharacterHp;
    _ref.read(selectedCharacterProvider.notifier).state = character;
    state = state.copyWith(
      battleLog: [
        ...state.battleLog,
        '${monster.name} ударил ${character.name} на ${monster.damage} урона!',
      ],
    );

    if (newCharacterHp <= 0) {
      final exGained = 1;
      character.ex += exGained;
      state = state.copyWith(isBattleOver: true);
      onBattleEnd(false);
      return;
    }
  }

  void startNewBattle() {
    state = BattleState(battleLog: [], isBattleOver: false);
  }
}
