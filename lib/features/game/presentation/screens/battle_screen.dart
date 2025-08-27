import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../view_models/game_view_model.dart';
import '../widgets/character_info_card.dart';
import '../widgets/monster_info_card.dart';
import 'level_up_screen.dart';

class BattleScreen extends ConsumerWidget {
  const BattleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameViewModelProvider);
    final game = ref.read(gameViewModelProvider.notifier);

    final hero = gameState.hero;
    final monster = gameState.monster;
    final battleLog = gameState.battleLog;
    final result = gameState.battleResult;

    return Scaffold(
      appBar: AppBar(
        title: Text('Бой'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CharacterInfoCard(character: hero),
            SizedBox(height: 20),
            if (monster != null) MonsterInfoCard(monster: monster),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: battleLog.length,
                itemBuilder: (context, index) => Text(battleLog[index]),
              ),
            ),
            if (result == BattleResult.inProgress && monster != null)
              ElevatedButton(
                onPressed: () async {
                  await game.attack();
                  final newResult = ref
                      .read(gameViewModelProvider)
                      .battleResult;

                  if (newResult != BattleResult.inProgress) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          newResult == BattleResult.playerWon
                              ? 'Победа! +2 ex'
                              : 'Поражение! +1 ex',
                        ),
                      ),
                    );

                    Future.delayed(Duration(seconds: 2), () {
                      if (!context.mounted) return;
                      if (newResult == BattleResult.playerWon) {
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
                  }
                },
                child: Text('Атаковать'),
              ),
            if (result != BattleResult.inProgress)
              ElevatedButton(
                onPressed: () async {
                  await game.finishBattle();
                  await game.startBattle();
                },
                child: Text('Начать новый бой'),
              ),
          ],
        ),
      ),
    );
  }
}
