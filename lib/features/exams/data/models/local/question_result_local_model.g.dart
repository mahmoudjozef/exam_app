// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_result_local_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionResultLocalModelAdapter
    extends TypeAdapter<QuestionResultLocalModel> {
  @override
  final typeId = 2;

  @override
  QuestionResultLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionResultLocalModel(
      id: fields[0] as String,
      question: fields[1] as String,
      isMultiple: fields[2] as bool,
      answers: (fields[3] as List).cast<AnswerLocalModel>(),
      correctKeys: (fields[4] as List).cast<String>(),
      selectedKeys: (fields[5] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuestionResultLocalModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.question)
      ..writeByte(2)
      ..write(obj.isMultiple)
      ..writeByte(3)
      ..write(obj.answers)
      ..writeByte(4)
      ..write(obj.correctKeys)
      ..writeByte(5)
      ..write(obj.selectedKeys);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionResultLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
