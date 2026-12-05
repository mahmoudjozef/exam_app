import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/domain/entities/subject_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

import '../models/responses/subjects_model.dart';



@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDatasource examRemoteDatasource;

  new(this.examRemoteDatasource);
  @override
  Future<BaseResponse<List<SubjectsEntity>>> getAllSubjects() async {
    final result = await examRemoteDatasource.getAllSubjects();

    switch (result) {
      case SuccessBaseResponse<GetAllSubjectsModel>():
        List<SubjectsEntity> subjects = result.data.subjects?.map((subjectModel) => subjectModel.toEntity()).toList() ?? [];
        return SuccessBaseResponse(data: subjects);
      case ErrorBaseResponse<GetAllSubjectsModel>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }
}
