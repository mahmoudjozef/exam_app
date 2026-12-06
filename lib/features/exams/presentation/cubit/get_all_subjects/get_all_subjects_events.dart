sealed class SubjectsEvents{}


class GetAllSubjectsEvent extends SubjectsEvents{}

class SearchSubjectsEvent extends SubjectsEvents{
  final String query;

   SearchSubjectsEvent(this.query);
}