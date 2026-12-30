// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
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

class ExamHistoryLocalModelAdapter extends TypeAdapter<ExamHistoryLocalModel> {
  @override
  final typeId = 3;

  @override
  ExamHistoryLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ExamHistoryLocalModel(
      examId: fields[0] as String,
      examTitle: fields[1] as String,
      subjectTitle: fields[2] as String,
      completedAt: fields[3] as DateTime,
      questionsCount: (fields[4] as num).toInt(),
      correct: (fields[5] as num).toInt(),
      wrong: (fields[6] as num).toInt(),
      durationMinutes: fields[7] == null ? 0 : (fields[7] as num).toInt(),
      elapsedSeconds: fields[8] == null ? 0 : (fields[8] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, ExamHistoryLocalModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.examId)
      ..writeByte(1)
      ..write(obj.examTitle)
      ..writeByte(2)
      ..write(obj.subjectTitle)
      ..writeByte(3)
      ..write(obj.completedAt)
      ..writeByte(4)
      ..write(obj.questionsCount)
      ..writeByte(5)
      ..write(obj.correct)
      ..writeByte(6)
      ..write(obj.wrong)
      ..writeByte(7)
      ..write(obj.durationMinutes)
      ..writeByte(8)
      ..write(obj.elapsedSeconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExamHistoryLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
