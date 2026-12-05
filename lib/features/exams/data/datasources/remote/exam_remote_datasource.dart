import 'package:exam_app/config/base_responce/base_responce.dart';

import '../../models/responses/subjects_model.dart';

abstract interface class ExamRemoteDatasource {
  Future<BaseResponse<GetAllSubjectsModel>> getAllSubjects();
}