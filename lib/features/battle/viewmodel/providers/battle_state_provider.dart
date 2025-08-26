import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../battle_state/battle_state.dart';
import '../notifier/battle_notifier.dart';

final battleStateProvider = StateNotifierProvider<BattleNotifier, BattleState>((ref) {
  return BattleNotifier(ref);
});
