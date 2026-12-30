import 'package:hive_ce/hive_ce.dart';
import 'package:exam_app/features/exams/data/models/local/answer_local_model.dart';
import 'package:exam_app/features/exams/data/models/local/question_result_local_model.dart';

@GenerateAdapters([
  AdapterSpec<AnswerLocalModel>(),
  AdapterSpec<QuestionResultLocalModel>(),
])
part 'hive_adapters.g.dart';
