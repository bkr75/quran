// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ayah.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AyahAdapter extends TypeAdapter<Ayah> {
  @override
  final int typeId = 2;

  @override
  Ayah read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Ayah(
      number: fields[0] as int,
      numberInSurah: fields[1] as int,
      text: fields[2] as String,
      juz: fields[3] as int,
      page: fields[4] as int,
      translation: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Ayah obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.number)
      ..writeByte(1)
      ..write(obj.numberInSurah)
      ..writeByte(2)
      ..write(obj.text)
      ..writeByte(3)
      ..write(obj.juz)
      ..writeByte(4)
      ..write(obj.page)
      ..writeByte(5)
      ..write(obj.translation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AyahAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AyahEnAdapter extends TypeAdapter<AyahEn> {
  @override
  final int typeId = 3;

  @override
  AyahEn read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AyahEn(
      text: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AyahEn obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.text);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AyahEnAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
