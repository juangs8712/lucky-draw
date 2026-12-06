
part of 'lottery_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@immutable 
final class LotteryState {
  final Lottery? selectedLottery;
  final List<Lottery> lotteryItems;
  final List<int> vpsWinners;

  // -----------------------------------------------------
  const LotteryState({ 
    this.selectedLottery,
    this.lotteryItems = const[],
    this.vpsWinners = const [],
  });
  // -----------------------------------------------------
  LotteryState copyWith({
    Lottery? selectedLottery,
    List<Lottery>? lotteryItems,
    List<int>? vpsWinners,
  }) => LotteryState(
      selectedLottery : selectedLottery ?? this.selectedLottery,
      lotteryItems    : lotteryItems    ?? this.lotteryItems,
      vpsWinners      : vpsWinners      ?? this.vpsWinners,
    );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

