import 'package:flutter/material.dart';
import '../../domain/models/monster.dart';

class MonsterInfoCard extends StatelessWidget {
  final Monster monster;

  const MonsterInfoCard({super.key, required this.monster});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Монстр: ${monster.name}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('HP: ${monster.hp}'),
            Text('Урон: ${monster.damage}'),
          ],
        ),
      ),
    );
  }
}
