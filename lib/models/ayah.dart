import 'package:hive/hive.dart';

part 'ayah.g.dart';

@HiveType(typeId: 2)
class Ayah extends HiveObject {
  @HiveField(0)
  final int number;

  @HiveField(1)
  final int numberInSurah;

  @HiveField(2)
  final String text;

  @HiveField(3)
  final int juz;

  @HiveField(4)
  final int page;

  @HiveField(5)
  String? translation;

  Ayah({
    required this.number,
    required this.numberInSurah,
    required this.text,
    required this.juz,
    required this.page,
    this.translation,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      number: json['number'],
      numberInSurah: json['numberInSurah'],
      text: json['text'],
      juz: json['juz'] ?? 1,
      page: json['page'] ?? 1,
      translation: json['translation'],
    );
  }
}

@HiveType(typeId: 3)
class AyahEn extends HiveObject {
  @HiveField(0)
  final String text;

  AyahEn({required this.text});

  factory AyahEn.fromJson(Map<String, dynamic> json) {
    return AyahEn(text: json['text']);
  }
}
