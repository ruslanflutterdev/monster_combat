class BattleState {
  final List<String> battleLog;
  final bool isBattleOver;

  BattleState({
    required this.battleLog,
    required this.isBattleOver,
  });

  BattleState copyWith({
    List<String>? battleLog,
    bool? isBattleOver,
  }) {
    return BattleState(
      battleLog: battleLog ?? this.battleLog,
      isBattleOver: isBattleOver ?? this.isBattleOver,
    );
  }
}
