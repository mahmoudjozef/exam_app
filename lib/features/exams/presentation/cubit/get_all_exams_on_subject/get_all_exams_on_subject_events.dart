sealed class ExamsEvents{}


class GetAllExamsOnSubjectEvent extends ExamsEvents{
  final String subjectId;

  GetAllExamsOnSubjectEvent(this.subjectId);
}