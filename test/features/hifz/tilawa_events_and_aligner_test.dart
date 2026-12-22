import 'package:flutter_test/flutter_test.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_capabilities_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_checker_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_position_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_unknown_event.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_error_formatter.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_word_aligner.dart';

void main() {
  group('TilawaEvent.fromJson', () {
    test('parses capabilities, position, checker, and unknown events', () {
      final caps = TilawaEvent.fromJson({
        'type': 'capabilities',
        'modelVersion': 'tilawa-v3-lite-c16-l256-int8',
        'referenceVersion': 'ref-v3',
        'supported': ['wrong_word', 'omitted_word'],
        'unsupported': ['qalqalah'],
        'tier': 'lite',
      });
      expect(caps, isA<TilawaCapabilitiesEvent>());
      expect((caps as TilawaCapabilitiesEvent).referenceVersion, 'ref-v3');

      final pos = TilawaEvent.fromJson({
        'type': 'position',
        'timeMs': 1240,
        'referenceVersion': 'ref-v3',
        'state': 'locked',
        'expected': {'surah': 1, 'ayah': 1, 'word': 2},
        'observed': [
          {
            'word': {'surah': 1, 'ayah': 1, 'word': 2},
            'span': {
              'start': {'surah': 1, 'ayah': 1, 'word': 1},
              'end': {'surah': 1, 'ayah': 1, 'word': 2},
            },
            'confidence': 0.94,
            'cost': 0.05,
            'per': 0.0,
          },
        ],
      });
      expect(pos, isA<TilawaPositionEvent>());
      expect(
        (pos as TilawaPositionEvent).bestObservedWord,
        const TilawaWordRef(surah: 1, ayah: 1, word: 2),
      );

      final checkerConfirmed =
          TilawaEvent.fromJson({
                'type': 'checker',
                'id': 'm1',
                'timeMs': 2400,
                'state': 'confirmed',
                'errorClass': 'wrong_word',
                'location': {'surah': 1, 'ayah': 2, 'word': 3},
                'confidence': 0.89,
              })
              as TilawaCheckerEvent;
      expect(checkerConfirmed.shouldDisplay, isTrue);
      expect(checkerConfirmed.shouldDismiss, isFalse);

      final checkerDue =
          TilawaEvent.fromJson({
                'type': 'checker',
                'id': 'm2',
                'timeMs': 3100,
                'state': 'suspected',
                'due': true,
                'errorClass': 'omitted_word',
                'location': {'surah': 1, 'ayah': 2, 'word': 4},
                'confidence': 0.81,
              })
              as TilawaCheckerEvent;
      expect(checkerDue.shouldDisplay, isTrue);

      final checkerResolved =
          TilawaEvent.fromJson({
                'type': 'checker',
                'id': 'm2',
                'timeMs': 4000,
                'state': 'resolved',
                'errorClass': 'omitted_word',
                'location': {'surah': 1, 'ayah': 2, 'word': 4},
                'confidence': 0.81,
              })
              as TilawaCheckerEvent;
      expect(checkerResolved.shouldDismiss, isTrue);

      final unknown = TilawaEvent.fromJson({'type': 'future_event'});
      expect(unknown, isA<TilawaUnknownEvent>());
    });

    test('maps download progress keys to stages', () {
      final refProgress = TilawaDownloadProgress.fromJson(const {
        'key': 'reference/ref-v3.json',
        'loaded': 400,
        'total': 800,
      });
      expect(refProgress.stage, TilawaDownloadStage.reference);
      expect(refProgress.fraction, 0.5);

      final modelProgress = TilawaDownloadProgress.fromJson(const {
        'key': 'tilawa-v3-lite-c16-l256-int8@1/model.onnx',
        'loaded': 100,
        'total': 100,
      });
      expect(modelProgress.stage, TilawaDownloadStage.model);
      expect(modelProgress.fraction, 1.0);
    });
  });

  group('TilawaWordAligner', () {
    test('skips standalone waqf marks when assigning 1-based word indices', () {
      final words = TilawaWordAligner.alignAyah(
        surahId: 2,
        ayahNumber: 2,
        uthmaniText:
            'ذَٰلِكَ ٱلْكِتَٰبُ لَا رَيْبَ ۛ فِيهِ ۛ هُدًى لِّلْمُتَّقِينَ',
      );
      final counted = words.where((w) => !w.isMarkOnly).toList();
      final marks = words.where((w) => w.isMarkOnly).toList();
      expect(marks.length, 2);
      expect(counted.length, 6);
      expect(
        counted.first.ref,
        const TilawaWordRef(surah: 2, ayah: 2, word: 1),
      );
      expect(counted.last.ref, const TilawaWordRef(surah: 2, ayah: 2, word: 6));
    });

    test('handles Basmalah and Muqattaat safely', () {
      final basmalah = TilawaWordAligner.alignAyah(
        surahId: 1,
        ayahNumber: 1,
        uthmaniText: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
      );
      expect(basmalah.length, 4);

      final muqattaat = TilawaWordAligner.alignAyah(
        surahId: 2,
        ayahNumber: 1,
        uthmaniText: 'الٓمٓ',
      );
      expect(muqattaat.length, 1);
      expect(
        muqattaat.first.ref,
        const TilawaWordRef(surah: 2, ayah: 1, word: 1),
      );
    });

    test('compares word refs in Quran order', () {
      const a = TilawaWordRef(surah: 2, ayah: 1, word: 1);
      const b = TilawaWordRef(surah: 2, ayah: 2, word: 1);
      const c = TilawaWordRef(surah: 2, ayah: 2, word: 3);
      expect(TilawaWordAligner.compareRefs(a, b) < 0, isTrue);
      expect(TilawaWordAligner.compareRefs(b, c) < 0, isTrue);
      expect(TilawaWordAligner.compareRefs(c, c), 0);
    });

    test('extracts a bounded context window around a target word', () {
      final words = TilawaWordAligner.alignAyah(
        surahId: 1,
        ayahNumber: 1,
        uthmaniText: 'كلمة١ كلمة٢ كلمة٣ كلمة٤ كلمة٥ كلمة٦ كلمة٧ كلمة٨',
      );
      final window = TilawaWordAligner.extractWindow(
        words,
        const TilawaWordRef(surah: 1, ayah: 1, word: 4),
        radius: 1,
      );
      expect(window.map((w) => w.text).toList(), ['كلمة٣', 'كلمة٤', 'كلمة٥']);
    });
  });

  group('TilawaErrorFormatter', () {
    test('classifies memorization vs pronunciation and formats duration', () {
      expect(TilawaErrorFormatter.isPronunciation('wrong_word'), isFalse);
      expect(TilawaErrorFormatter.isPronunciation('omitted_word'), isFalse);
      expect(TilawaErrorFormatter.isPronunciation('ghunna'), isTrue);
      expect(TilawaErrorFormatter.isPronunciation('consonant_other'), isTrue);
      expect(TilawaErrorFormatter.formatDuration(75), '01:15');
      expect(TilawaErrorFormatter.formatDuration(-5), '00:00');
    });
  });
}
