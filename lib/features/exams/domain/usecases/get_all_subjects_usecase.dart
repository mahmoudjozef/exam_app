
import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUseCase{
  final ExamRepo examRepo;

  new(this.examRepo);

  Future<BaseResponse<List<SubjectsEntity>>>call(){
    return examRepo.getAllSubjects();
  }
}