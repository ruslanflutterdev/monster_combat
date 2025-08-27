import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../view_models/game_view_model.dart';
import 'battle_screen.dart';

class LevelUpScreen extends ConsumerWidget {
  const LevelUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameViewModelProvider);
    final game = ref.read(gameViewModelProvider.notifier);

    final hero = gameState.hero;
    final canUpgrade = hero.ex >= 4;

    return Scaffold(
      appBar: AppBar(title: Text('Прокачка')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Очки прокачки: ${hero.ex} ex',
                  style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: canUpgrade
                    ? () async {
                  await game.levelUpDamage();
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BattleScreen()),
                  );
                }
                    : null,
                child: Text('Прокачать урон (+2)'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: canUpgrade
                    ? () async {
                  await game.levelUpHP();
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BattleScreen()),
                  );
                }
                    : null,
                child: Text('Прокачать жизни (+10)'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BattleScreen()),
                  );
                },
                child: Text('Пропустить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
