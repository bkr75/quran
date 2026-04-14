import 'package:quran/models/surah.dart';
import 'package:quran/models/ayah.dart';

class QuranState {
  final List<Surah> surahs;
  final List<Ayah> ayahs;
  final List<AyahEn> ayahsEn;
  final bool loadingSurahs;
  final bool loadingAyahs;
  final String? error;
  final bool isDark;
  final Surah? currentSurah;

  QuranState({
    this.surahs = const [],
    this.ayahs = const [],
    this.ayahsEn = const [],
    this.loadingSurahs = false,
    this.loadingAyahs = false,
    this.error,
    this.isDark = false,
    this.currentSurah,
  });

  QuranState copyWith({
    List<Surah>? surahs,
    List<Ayah>? ayahs,
    List<AyahEn>? ayahsEn,
    bool? loadingSurahs,
    bool? loadingAyahs,
    String? error,
    bool? isDark,
    Surah? currentSurah,
  }) {
    return QuranState(
      surahs: surahs ?? this.surahs,
      ayahs: ayahs ?? this.ayahs,
      ayahsEn: ayahsEn ?? this.ayahsEn,
      loadingSurahs: loadingSurahs ?? this.loadingSurahs,
      loadingAyahs: loadingAyahs ?? this.loadingAyahs,
      error: error,
      isDark: isDark ?? this.isDark,
      currentSurah: currentSurah ?? this.currentSurah,
    );
  }
}
