import 'package:equatable/equatable.dart';

class ExamResultEntity extends Equatable {
  final int correct;
  final int wrong;

  const ExamResultEntity({required this.correct, required this.wrong});

  int get total => correct + wrong;

  int get percentage => total == 0 ? 0 : (correct * 100 / total).round();

  @override
  List<Object?> get props => [correct, wrong];
}
