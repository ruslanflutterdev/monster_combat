import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../battle/view/screens/battle_screen.dart';
import '../../viewmodel/providers/character_list_provider.dart';
import '../../viewmodel/providers/selected_character_provider.dart';
import 'character_creation_screen.dart';

class MainMenuScreen extends ConsumerWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charactersAsync = ref.watch(characterListProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Главное меню')),
      body: charactersAsync.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Ошибка: $err')),
        data: (characters) {
          if (characters.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('У вас нет персонажей.'),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CharacterCreationScreen(),
                        ),
                      );
                    },
                    child: Text('Создать персонажа'),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              final character = characters[index];
              return ListTile(
                title: Text(character.name),
                subtitle: Text(
                  'Тип: ${character.type}, Уровень: ${character.level}',
                ),
                onTap: () {
                  ref.read(selectedCharacterProvider.notifier).state =
                      character;
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BattleScreen()),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
