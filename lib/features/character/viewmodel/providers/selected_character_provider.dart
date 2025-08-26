import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/repositories/character_repository.dart';


// Провайдер для хранения текущего персонажа
final selectedCharacterProvider = StateProvider<Character?>((ref) => null);
