import 'package:quran/models/ayah.dart';
import 'package:quran/models/surah.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

class QuranService {
  late Dio dio;

  QuranService() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.alquran.cloud/v1',
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        headers: {'Accept': 'application/json'},
      ),
    );
  }

  Future<List<Surah>> getSurahs() async {
    try {
      final surahBox = Hive.box<Surah>('Surah');
      if (surahBox.isNotEmpty) return surahBox.values.toList();

      final response = await dio.get('/surah');
      final body = response.data['data'] as List;
      final surah = body.map((e) => Surah.fromJson(e)).toList();
      await surahBox.addAll(surah);
      return surah;
    } on DioException {
      rethrow;
    }
  }

  Future<List<Ayah>> getAyah(int surahNumber) async {
    try {
      final ayahBox = Hive.box<List>('AyahAr');

      final cachedAyahs = ayahBox.get(surahNumber);
      if (cachedAyahs != null) {
        return cachedAyahs.cast<Ayah>();
      }

      final response = await dio.get('/surah/$surahNumber/quran-uthmani');
      final body = response.data['data']['ayahs'] as List;
      final ayahs = body.map((e) => Ayah.fromJson(e)).toList();

      await ayahBox.put(surahNumber, ayahs);
      return ayahs;
    } on DioException {
      rethrow;
    }
  }

  Future<List<AyahEn>> getAyahEn(int surahNumber) async {
    try {
      final ayahBox = Hive.box<List>('AyahEn');

      final cachedAyahs = ayahBox.get(surahNumber);
      if (cachedAyahs != null) {
        return cachedAyahs.cast<AyahEn>();
      }

      final response = await dio.get('/surah/$surahNumber/en.asad');
      final body = response.data['data']['ayahs'] as List;
      final ayahsEn = body.map((e) => AyahEn.fromJson(e)).toList();

      await ayahBox.put(surahNumber, ayahsEn);
      return ayahsEn;
    } on DioException {
      rethrow;
    }
  }
}

// final box = Hive.box<Surah>('surahs');
// if (box.isNotEmpty) return box.values.toList();

// final res = await _dio.get('/surah');
// final list = (res.data['data'] as List).map((e) => Surah.fromJson(e)).toList();
// await box.addAll(list);
// return list;
