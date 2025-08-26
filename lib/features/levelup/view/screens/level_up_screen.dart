import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:monster_combat/features/battle/view/screens/battle_screen.dart';
import '../../../character/models/repositories/character_repository.dart';
import '../../../character/viewmodel/providers/character_repository_provider.dart';
import '../../../character/viewmodel/providers/selected_character_provider.dart';

class LevelUpScreen extends ConsumerWidget {
  const LevelUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final character = ref.watch(selectedCharacterProvider)!;
    final bool canUpgrade = character.ex >= 4;

    return Scaffold(
      appBar: AppBar(title: Text('Прокачка')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Очки прокачки: ${character.ex} ex',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: canUpgrade
                    ? () {
                        final updatedCharacter = Character(
                          name: character.name,
                          type: character.type,
                          hp: character.hp,
                          damage: character.damage + 2,
                          level: character.level + 1,
                          ex: character.ex - 4,
                        );
                        ref.read(selectedCharacterProvider.notifier).state =
                            updatedCharacter;
                        ref
                            .read(characterRepositoryProvider)
                            .saveCharacter(updatedCharacter);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BattleScreen(),
                          ),
                        );
                      }
                    : null,
                child: Text('Прокачать урон (+2)'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: canUpgrade
                    ? () {
                        final updatedCharacter = Character(
                          name: character.name,
                          type: character.type,
                          hp: character.hp + 10,
                          damage: character.damage,
                          level: character.level + 1,
                          ex: character.ex - 4,
                        );
                        ref.read(selectedCharacterProvider.notifier).state =
                            updatedCharacter;
                        ref
                            .read(characterRepositoryProvider)
                            .saveCharacter(updatedCharacter);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BattleScreen(),
                          ),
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
