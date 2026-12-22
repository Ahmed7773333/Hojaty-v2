import 'package:equatable/equatable.dart';
import 'package:hojaty/features/quran/data/models/quran_quarter_item_model.dart';

class QuranHizbGroupModel extends Equatable {
  final int hizbNumber;
  final List<QuranQuarterItemModel> quarters;
  final int startPage;

  const QuranHizbGroupModel({
    required this.hizbNumber,
    required this.quarters,
    required this.startPage,
  });

  @override
  List<Object?> get props => [hizbNumber, quarters, startPage];
}
