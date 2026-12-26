// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_local_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnswerLocalModelAdapter extends TypeAdapter<AnswerLocalModel> {
  @override
  final typeId = 1;

  @override
  AnswerLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnswerLocalModel(
      key: fields[0] as String,
      answer: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AnswerLocalModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.key)
      ..writeByte(1)
      ..write(obj.answer);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnswerLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
