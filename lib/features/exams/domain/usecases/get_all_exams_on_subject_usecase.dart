


import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllExamsOnSubjectUseCase {
  final ExamRepo examRepo;

  GetAllExamsOnSubjectUseCase(this.examRepo);
  Future<BaseResponse<List<ExamEntity>>>call(String subjectId){
    return examRepo.getAllExamsOnSubject(subjectId);
  }
}