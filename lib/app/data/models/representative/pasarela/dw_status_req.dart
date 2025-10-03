class DWStatusReq
{
  String checkoutId;

  DWStatusReq({required this.checkoutId});

  Map<String, String> getParams()
  {
    Map<String, String> queryParams = {
      'checkoutId': checkoutId
    };
    return queryParams;
  }
}