class TokenizeCart {

  final String cardBin;
  final String resultId;
  final String cardBrand;
  final String cardLast4;
  final String cardHolder;


  TokenizeCart({required this.resultId, required this.cardBrand,
    required this.cardHolder, required this.cardBin, required this.cardLast4});

  factory TokenizeCart.fromJson(Map<String, dynamic> json) {
    return TokenizeCart(
        cardBin: json['CardBin'],
        resultId: json['ResultId'],
        cardBrand: json['CardBrand'],
        cardLast4: json['CardLast4'],
        cardHolder: json['CardHolder']
    );
  }

  Map<String, String> getParams()
  {
    Map<String, String> queryParams = {
      'CardBin': cardBin,
      'ResultId': resultId,
      'CardBrand': cardBrand,
      'CardLast4': cardLast4,
      'CardHolder': cardHolder
    };
    return queryParams;
  }


}