import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:monster_combat/features/battle/view/screens/battle_screen.dart';
import '../../models/repositories/character_repository.dart';
import '../../viewmodel/providers/character_repository_provider.dart';
import '../../viewmodel/providers/selected_character_provider.dart';

class CharacterCreationScreen extends ConsumerStatefulWidget {
  const CharacterCreationScreen({super.key});

  @override
  ConsumerState<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState
    extends ConsumerState<CharacterCreationScreen> {
  late final TextEditingController _nameController;
  String _selectedType = 'Мечник';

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
    return Scaffold(
      appBar: AppBar(title: Text('Создание персонажа')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Имя персонажа'),
            ),
            SizedBox(height: 16),
            DropdownButton<String>(
              value: _selectedType,
              items: ['Мечник', 'Лучник', 'Танк']
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                });
              },
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final newCharacter = Character(
                  name: _nameController.text,
                  type: _selectedType,
                );
                await ref
                    .read(characterRepositoryProvider)
                    .saveCharacter(newCharacter);
                ref.read(selectedCharacterProvider.notifier).state =
                    newCharacter;
                if(!context.mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => BattleScreen()),
                );
              },
              child: Text('Начать игру'),
            ),
          ],
        ),
      ),
    );
  }
}
