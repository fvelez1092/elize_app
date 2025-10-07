class DWTokenCardRsp {
  String codRsp;
  String msjRsp;
  String? resultId;

  DWTokenCardRsp({required this.codRsp, required this.msjRsp, this.resultId});

  factory DWTokenCardRsp.fromJson(Map<String, dynamic> json) {
    return DWTokenCardRsp(codRsp: json['CodRsp'], msjRsp: json['MsjRsp'], resultId: json['ResultId']);
  }

  Map<String, String> getParams() {
    Map<String, String> queryParams = {'CodRsp': codRsp, 'MsjRsp': msjRsp, 'ResultId': resultId ?? ""};
    return queryParams;
  }
}
