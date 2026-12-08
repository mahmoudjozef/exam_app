import 'package:equatable/equatable.dart';

class AnswerEntity extends Equatable {
  final String? answer;
  final String? key;
  AnswerEntity({this.answer, this.key});


  @override
  List<Object?> get props => [answer, key];
}
