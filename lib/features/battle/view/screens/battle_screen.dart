import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:monster_combat/features/battle/view/widgets/character_info_card.dart';
import '../../../character/viewmodel/providers/character_repository_provider.dart';
import '../../../character/viewmodel/providers/selected_character_provider.dart';
import '../../../levelup/view/screens/level_up_screen.dart';
import '../../models/models.dart';
import '../../viewmodel/providers/battle_state_provider.dart';
import '../../viewmodel/providers/monster_provider.dart';
import '../widgets/monster_info_card.dart';

class BattleScreen extends ConsumerWidget {
  const BattleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final character = ref.watch(selectedCharacterProvider)!;
    final monster = ref.watch(monsterProvider);
    final battleState = ref.watch(battleStateProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Бой')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CharacterInfoCard(character: character),
            SizedBox(height: 20),
            MonsterInfoCard(monster: monster),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: battleState.battleLog.length,
                itemBuilder: (context, index) {
                  return Text(battleState.battleLog[index]);
                },
              ),
            ),
            if (!battleState.isBattleOver)
              ElevatedButton(
                onPressed: () {
                  ref
                      .read(battleStateProvider.notifier)
                      .performAttack(
                        character,
                        monster,
                        onBattleEnd: (isWin) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isWin
                                    ? 'Победа! Вы заработали 2 ex.'
                                    : 'Поражение! Вы заработали 1 ex.',
                              ),
                            ),
                          );
                          ref
                              .read(characterRepositoryProvider)
                              .saveCharacter(character);

                          Future.delayed(Duration(seconds: 2), () {
                            if (!context.mounted) return;
                            if (isWin) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LevelUpScreen(),
                                ),
                              );
                            } else {
                              Navigator.pop(context);
                            }
                          });
                        },
                      );
                },
                child: Text('Атаковать'),
              ),
            if (battleState.isBattleOver)
              ElevatedButton(
                onPressed: () {
                  ref.read(battleStateProvider.notifier).startNewBattle();
                  ref.read(monsterProvider.notifier).state = Monster(
                    name: 'Гоблин',
                    hp: 50,
                    damage: 8,
                  );
                },
                child: Text('Начать новый бой'),
              ),
          ],
        ),
      ),
    );
  }
}
