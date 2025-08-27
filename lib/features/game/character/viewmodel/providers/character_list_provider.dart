import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/repositories/character_repository.dart';
import 'character_repository_provider.dart';


// Провайдер, который получает список персонажей
final characterListProvider = FutureProvider<List<Character>>((ref) async {
  final repo = ref.read(characterRepositoryProvider);
  return repo.getCharacters();
});
