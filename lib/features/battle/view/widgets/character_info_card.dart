import 'package:flutter/material.dart';
import '../../../character/models/repositories/character_repository.dart';

class CharacterInfoCard extends StatelessWidget {
  final Character character;

  const CharacterInfoCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Игрок: ${character.name}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Тип: ${character.type}'),
            Text('HP: ${character.hp}'),
            Text('Урон: ${character.damage}'),
            Text('Уровень: ${character.level}'),
            Text('Очки: ${character.ex} ex'),
          ],
        ),
      ),
    );
  }
}
