class KalkulatorState {
  final double hasil;

  KalkulatorState({required this.hasil});

  factory KalkulatorState.initial() {
    return KalkulatorState(hasil: 0);
  }
}
