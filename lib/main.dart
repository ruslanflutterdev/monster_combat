import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/database/database.dart';
import 'features/game/data/repositories/game_repository.dart';
import 'features/game/presentation/screens/character_selection_screen.dart';
import 'features/game/presentation/screens/game_screen.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepository(ref.watch(databaseProvider));
});

final hasCharacterProvider = FutureProvider<bool>((ref) async {
  final database = ref.read(databaseProvider);
  final characters = await database.select(database.characters).get();
  return characters.isNotEmpty;
});

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasCharacterAsync = ref.watch(hasCharacterProvider);

    return MaterialApp(
      title: 'Monster Combat',
      home: hasCharacterAsync.when(
        loading: () =>
            Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (error, stack) =>
            Scaffold(body: Center(child: Text('Ошибка: $error'))),
        data: (hasCharacter) =>
        hasCharacter ? GameScreen() : CharacterSelectionScreen(),// тут задумка, если есть герой сохраненый, то выходит экран игры если нет, то экран выбора
      ),
    );
  }
}
