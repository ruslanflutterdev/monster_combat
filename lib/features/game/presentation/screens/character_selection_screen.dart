import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../main.dart';
import '../../../../core/database/database.dart';
import '../view_models/game_view_model.dart';
import 'battle_screen.dart';

class CharacterCreationScreen extends ConsumerStatefulWidget {
  const CharacterCreationScreen({super.key});

  @override
  ConsumerState<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState
    extends ConsumerState<CharacterCreationScreen> {
  late final TextEditingController _nameController;
  String _selectedType = 'warrior';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.read(gameViewModelProvider.notifier);
    final gameRepo = ref.read(gameRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Создание персонажа')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Имя персонажа'),
            ),
            const SizedBox(height: 16),

            DropdownButton<String>(
              value: _selectedType,
              items: gameRepo.getAvailableTypes().map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(gameRepo.getTypeDisplayName(type)), // перевод
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                });
              },
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final newHero = Character(
                  id: 1,
                  name: _nameController.text,
                  type: _selectedType,
                  hp: 100,
                  maxHp: 100,
                  damage: 10,
                  level: 1,
                  ex: 0,
                );

                await ref.read(gameRepositoryProvider).updateCharacter(newHero);
                await game.loadCharacter();
                await game.startBattle();

                if (!context.mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const BattleScreen()),
                );
              },
              child: const Text('Начать игру'),
            ),
          ],
        ),
      ),
    );
  }
}
