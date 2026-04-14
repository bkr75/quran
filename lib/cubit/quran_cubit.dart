import 'package:quran/models/surah.dart';
import 'package:quran/service/surah_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'quran_state.dart';

class QuranCubit extends Cubit<QuranState> {
  final QuranService _service = QuranService();

  QuranCubit() : super(QuranState()) {
    _initTheme();
  }

  void _initTheme() {
    final box = Hive.box('settings');
    final savedTheme = box.get('isDark', defaultValue: false);
    emit(state.copyWith(isDark: savedTheme));
  }

  Future<void> loadSurahs() async {
    if (state.surahs.isNotEmpty) return;

    emit(state.copyWith(loadingSurahs: true, error: null));
    try {
      final fetchedSurahs = await _service.getSurahs();
      emit(state.copyWith(loadingSurahs: false, surahs: fetchedSurahs));
    } catch (e) {
      emit(state.copyWith(loadingSurahs: false, error: e.toString()));
    }
  }

  Future<void> loadSurahAyah(Surah surah) async {
    emit(
      state.copyWith(
        loadingAyahs: true,
        currentSurah: surah,
        ayahs: [],
        ayahsEn: [],
        error: null,
      ),
    );
    try {
      final fetchedAyahs = await _service.getAyah(surah.number);
      final fetchedAyahsEn = await _service.getAyahEn(surah.number);
      emit(
        state.copyWith(
          loadingAyahs: false,
          ayahs: fetchedAyahs,
          ayahsEn: fetchedAyahsEn,
        ),
      );
    } catch (e) {
      emit(state.copyWith(loadingAyahs: false, error: e.toString()));
    }
  }

  Future<void> toggleTheme() async {
    final newTheme = !state.isDark;
    emit(state.copyWith(isDark: newTheme));
    final box = Hive.box('settings');
    await box.put('isDark', newTheme);
  }
}
