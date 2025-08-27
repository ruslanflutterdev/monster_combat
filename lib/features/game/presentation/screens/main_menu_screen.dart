import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../view_models/game_view_model.dart';
import 'battle_screen.dart';
import 'character_selection_screen.dart';

class MainMenuScreen extends ConsumerWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameViewModelProvider);
    final game = ref.read(gameViewModelProvider.notifier);

    final hero = gameState.hero;

    return Scaffold(
      appBar: AppBar(title: Text('Главное меню')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hero.name.isEmpty)
              Column(children: [Text('У вас нет героя.'), SizedBox(height: 16)])
            else
              Column(
                children: [
                  Text(
                    '${hero.name} (Тип: ${game.getHeroTypeDisplayName()}, Уровень: ${hero.level})',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      await game.startBattle();
                      if (!context.mounted) return;
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => BattleScreen()),
                      );
                    },
                    child: Text('Начать бой'),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () async {
                      await game.deleteHero();
                    },
                    child: Text('Удалить героя'),
                  ),
                  SizedBox(height: 32),
                ],
              ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CharacterCreationScreen(),
                  ),
                );
              },
              child: Text('Создать героя'),
            ),
          ],
        ),
      ),
    );
  }
}
