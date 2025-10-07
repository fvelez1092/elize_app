class DWStatusRsp {
  String? CodRsp;
  String? MsjRsp;
  String? ResultId;
  String? RegistrationId;
  String? ResultCode;
  String? ResultStatus;
  String? ResultDescription;
  String? CardBrand;
  String? CardBin;
  String? CardLast4;
  String? CardHolder;
  String? DetailAcquirer;
  String? DetailResponse;
  String? DetailAuth;
  String? DetailBatchNo;
  String? DetailRef;
  String? DetailExtDesc;
  String? DetailInterest;
  String? DetailTotal;

  DWStatusRsp(
      {this.CodRsp,
      this.MsjRsp,
      this.ResultId,
      this.RegistrationId,
      this.ResultCode,
      this.ResultStatus,
      this.ResultDescription,
      this.CardBrand,
      this.CardBin,
      this.CardLast4,
      this.CardHolder,
      this.DetailAcquirer,
      this.DetailResponse,
      this.DetailAuth,
      this.DetailBatchNo,
      this.DetailRef,
      this.DetailExtDesc,
      this.DetailInterest,
      this.DetailTotal});

  factory DWStatusRsp.fromJson(Map<String, dynamic> json) {
    return DWStatusRsp(
        CodRsp: json['CodRsp'],
        MsjRsp: json['MsjRsp'],
        ResultId: json['ResultId'],
        RegistrationId: json['RegistrationId'],
        ResultCode: json['ResultCode'],
        ResultStatus: json['ResultStatus'],
        ResultDescription: json['ResultDescription'],
        CardBrand: json['CardBrand'],
        CardBin: json['CardBin'],
        CardLast4: json['CardLast4'],
        CardHolder: json['CardHolder'],
        DetailAcquirer: json['DetailAcquirer'],
        DetailResponse: json['DetailResponse'],
        DetailAuth: json['DetailAuth'],
        DetailBatchNo: json['DetailBatchNo'],
        DetailRef: json['DetailRef'],
        DetailExtDesc: json['DetailExtDesc'],
        DetailInterest: json['DetailInterest'],
        DetailTotal: json['DetailTotal']);
  }
}
