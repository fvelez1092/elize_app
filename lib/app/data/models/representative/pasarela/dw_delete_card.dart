class DWDeleteCard
{
  String cardId;

  DWDeleteCard({required this.cardId});

  Map<String, String> getParams()
  {
    Map<String, String> queryParams = {
      'id': cardId
    };
    return queryParams;
  }
}