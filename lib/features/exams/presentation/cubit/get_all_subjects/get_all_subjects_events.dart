sealed class ExamsEvents{}


class GetAllSubjectsEvent extends ExamsEvents{}

class SearchSubjectsEvent extends ExamsEvents{
  final String query;

   SearchSubjectsEvent(this.query);
}