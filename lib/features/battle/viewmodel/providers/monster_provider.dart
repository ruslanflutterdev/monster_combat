import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/models.dart';

// Заглушка для генерации монстра
final monsterProvider = StateProvider((ref) => Monster(name: 'Гоблин', hp: 50, damage: 8));
