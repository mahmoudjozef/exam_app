import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/features/exams/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam_app/features/exams/data/models/responses/exams_response_model.dart';
import 'package:exam_app/features/exams/domain/entities/exam_entity.dart';
import 'package:exam_app/features/exams/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';



@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamRemoteDatasource examRemoteDatasource;

  new(this.examRemoteDatasource);
  @override
  Future<BaseResponse<List<ExamEntity>>> getAllExams() async {
    final result = await examRemoteDatasource.getAllExams();

    switch (result) {
      case SuccessBaseResponse<ExamResponseModel>():
        List<ExamEntity> exams =
            result.data.exams
                ?.map((exam) => ExamEntity(exam.title ?? ""))
                .toList() ??
            [];
        return SuccessBaseResponse<List<ExamEntity>>(data: exams);
      case ErrorBaseResponse<ExamResponseModel>():
        return ErrorBaseResponse.fromErrorMessage(result.errorMessage);
    }
  }
}
