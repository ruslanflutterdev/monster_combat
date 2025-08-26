import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/repositories/character_repository.dart';


// Заглушка для получения данных из Drift
final characterRepositoryProvider = Provider((ref) => CharacterRepository());
