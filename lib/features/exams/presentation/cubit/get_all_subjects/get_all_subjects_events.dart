sealed class ExamsEvents{}


class GetAllExamsEvent extends ExamsEvents{}

class SearchExamsEvent extends ExamsEvents{
  final String query;

   SearchExamsEvent(this.query);
}