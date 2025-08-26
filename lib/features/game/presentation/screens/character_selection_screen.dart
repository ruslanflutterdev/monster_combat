import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import '../../../../core/database/database.dart';
import '../../../../main.dart';
import 'game_screen.dart';

class CharacterSelectionScreen extends ConsumerStatefulWidget {
  const CharacterSelectionScreen({super.key});

  @override
  ConsumerState<CharacterSelectionScreen> createState() =>
      _CharacterSelectionScreenState();
}

class _CharacterSelectionScreenState
    extends ConsumerState<CharacterSelectionScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _selectedType;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _selectCharacter(String type) {
    setState(() {
      _selectedType = type;
    });
  }

  Future<void> _startGame() async {
    if (_selectedType == null || _nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Выберите тип персонажа и введите имя')),
      );
      return;
    }

    final repository = ref.read(gameRepositoryProvider);
    final database = ref.read(databaseProvider);

    final (baseHp, baseDamage) = _getBaseStats(_selectedType!);

    final companion = CharactersCompanion(
      name: drift.Value(_nameController.text),
      type: drift.Value(_selectedType!),
      hp: drift.Value(baseHp),
      maxHp: drift.Value(baseHp),
      damage: drift.Value(baseDamage),
      level: drift.Value(1),
      ex: drift.Value(0),
    );

    try {
      await database.delete(database.characters).go();

      await database.into(database.characters).insert(companion);

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const GameScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Ошибка создания персонажа: $e')));
    }
  }

  (int, int) _getBaseStats(String type) {
    switch (type) {
      case 'warrior':
        return (100, 15); // HP, Damage
      case 'archer':
        return (80, 20);
      case 'tank':
        return (120, 10);
      default:
        return (100, 10);
    }
  }

  String _getTypeDescription(String type) {
    switch (type) {
      case 'warrior':
        return 'Сбалансированный боец с хорошим уроном и здоровьем';
      case 'archer':
        return 'Дальний боец с высоким уроном, но низким здоровьем';
      case 'tank':
        return 'Защитник с большим запасом здоровья, но низким уроном';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final repository = ref.read(gameRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Выбор персонажа')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Имя персонажа',
                border: OutlineInputBorder(),
              ),
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
            ),
            SizedBox(height: 20),
            Text(
              'Выберите класс:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: [
                  _CharacterCard(
                    type: 'warrior',
                    displayName: repository.getTypeDisplayName('warrior'),
                    description: _getTypeDescription('warrior'),
                    baseHp: 100,
                    baseDamage: 15,
                    isSelected: _selectedType == 'warrior',
                    onSelect: _selectCharacter,
                  ),
                  _CharacterCard(
                    type: 'archer',
                    displayName: repository.getTypeDisplayName('archer'),
                    description: _getTypeDescription('archer'),
                    baseHp: 80,
                    baseDamage: 20,
                    isSelected: _selectedType == 'archer',
                    onSelect: _selectCharacter,
                  ),
                  _CharacterCard(
                    type: 'tank',
                    displayName: repository.getTypeDisplayName('tank'),
                    description: _getTypeDescription('tank'),
                    baseHp: 120,
                    baseDamage: 10,
                    isSelected: _selectedType == 'tank',
                    onSelect: _selectCharacter,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _startGame,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('Начать игру'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CharacterCard extends StatelessWidget {
  final String type;
  final String displayName;
  final String description;
  final int baseHp;
  final int baseDamage;
  final bool isSelected;
  final Function(String) onSelect;

  const _CharacterCard({
    required this.type,
    required this.displayName,
    required this.description,
    required this.baseHp,
    required this.baseDamage,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected ? Colors.blue[50] : null,
      elevation: isSelected ? 4 : 1,
      child: InkWell(
        onTap: () => onSelect(type),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                displayName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.blue : Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Text(description),
              SizedBox(height: 8),
              Row(
                children: [
                  _StatItem(icon: Icons.favorite, value: '$baseHp HP'),
                  SizedBox(width: 16),
                  _StatItem(
                    icon: Icons.local_fire_department,
                    value: '$baseDamage урона',
                  ),
                ],
              ),
              if (isSelected) Icon(Icons.check_circle, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;

  const _StatItem({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        SizedBox(width: 4),
        Text(value),
      ],
    );
  }
}
