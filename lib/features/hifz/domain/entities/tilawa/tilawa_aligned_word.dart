import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

/// A single tokenized display span mapped to an optional 1-based Tilawa word index.
class TilawaAlignedWord extends Equatable {
  final String text;
  final TilawaWordRef? ref;
  final bool isMarkOnly;

  const TilawaAlignedWord({
    required this.text,
    required this.isMarkOnly,
    this.ref,
  });

  @override
  List<Object?> get props => [text, ref, isMarkOnly];
}

