import 'package:hojaty/features/hifz/domain/entities/reciter.dart';
import 'package:hojaty/features/hifz/domain/utils/global_ayah_mapper.dart';

/// Registry of memorization reciters with EveryAyah primary, Islamic Network fallback,
/// and MP3Quran full-surah stream servers.
class ReciterRegistry {
  const ReciterRegistry._();

  static const Reciter maherAlMuaiqly = Reciter(
    id: 'maher_128',
    nameAr: 'ماهر المعيقلي',
    nameEn: 'Maher Al-Muaiqly',
    everyAyahFolder128: 'MaherAlMuaiqly128kbps',
    everyAyahFolder64: 'Maher_AlMuaiqly_64kbps',
    islamicNetEdition: 'ar.mahermuaiqly',
  );

  static const Reciter husaryMuallim = Reciter(
    id: 'husary_muallim',
    nameAr: 'محمود خليل الحصري (المعلم)',
    nameEn: 'Al-Husary (Muallim)',
    everyAyahFolder128: 'Husary_Muallim_128kbps',
    islamicNetEdition: 'ar.husarymujawwad',
  );

  static const Reciter husaryMurattal = Reciter(
    id: 'husary_64',
    nameAr: 'محمود خليل الحصري (مرتل)',
    nameEn: 'Al-Husary (Murattal)',
    everyAyahFolder128: 'Husary_128kbps',
    everyAyahFolder64: 'Husary_64kbps',
    islamicNetEdition: 'ar.husary',
  );

  static const Reciter minshawiMurattal = Reciter(
    id: 'minshawi_128',
    nameAr: 'محمد صديق المنشاوي (مرتل)',
    nameEn: 'Al-Minshawi (Murattal)',
    everyAyahFolder128: 'Minshawy_Murattal_128kbps',
    islamicNetEdition: 'ar.minshawi',
  );

  static const Reciter alafasy = Reciter(
    id: 'alafasy_128',
    nameAr: 'مشاري راشد العفاسي',
    nameEn: 'Mishary Alafasy',
    everyAyahFolder128: 'Alafasy_128kbps',
    everyAyahFolder64: 'Alafasy_64kbps',
    islamicNetEdition: 'ar.alafasy',
  );

  static const List<Reciter> all = <Reciter>[
    maherAlMuaiqly,
    husaryMuallim,
    husaryMurattal,
    minshawiMurattal,
    alafasy,
  ];

  static const Map<String, String> _fullSurahServers = <String, String>{
    'maher_128': 'https://server12.mp3quran.net/maher/',
    'husary_muallim': 'https://server13.mp3quran.net/husr/',
    'husary_64': 'https://server13.mp3quran.net/husr/',
    'minshawi_128': 'https://server10.mp3quran.net/minsh/',
    'alafasy_128': 'https://server8.mp3quran.net/afs/',
  };

  static Reciter byId(String id) {
    for (final reciter in all) {
      if (reciter.id == id) return reciter;
    }
    return maherAlMuaiqly;
  }

  static String fullSurahServerUrl(Reciter reciter) {
    return _fullSurahServers[reciter.id] ??
        'https://server12.mp3quran.net/maher/';
  }

  static String fullSurahUrl(Reciter reciter, int surahId) {
    final server = fullSurahServerUrl(reciter);
    final sss = GlobalAyahMapper.padThree(surahId);
    return '$server$sss.mp3';
  }

  static String primaryUrl(
    Reciter reciter,
    int surah,
    int ayah,
    AudioQuality quality,
  ) {
    final folder = reciter.resolveEveryAyahFolder(quality);
    final sss = GlobalAyahMapper.padThree(surah);
    final aaa = GlobalAyahMapper.padThree(ayah);
    return 'https://everyayah.com/data/$folder/$sss$aaa.mp3';
  }

  static String fallbackUrl(
    Reciter reciter,
    int globalAyahId,
    AudioQuality quality,
  ) {
    final bitrate = quality == AudioQuality.kbps64 ? 64 : 128;
    return 'https://cdn.islamic.network/quran/audio/$bitrate/${reciter.islamicNetEdition}/$globalAyahId.mp3';
  }
}
