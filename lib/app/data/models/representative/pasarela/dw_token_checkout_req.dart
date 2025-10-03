class DWTokenCheckOutReq
{
  String Token;
  String ClienteDocId;
  String ClientePNombre;
  String ClientePApellido;
  String ClienteEmail;
  String ClienteIP;
  String EnvioDireccion;
  double Valor_Base0;
  double Valor_BaseImp;
  double Valor_IVA;
  double Valor_Total;
  int Credito_Tipo;
  int Credito_Meses;

  DWTokenCheckOutReq({
    required this.ClienteDocId,
    required this.ClientePNombre,
    required this.ClientePApellido,
    required this.ClienteEmail,
    required this.ClienteIP,
    required this.EnvioDireccion,
    required this.Valor_Base0,
    required this.Valor_BaseImp,
    required this.Valor_IVA,
    required this.Valor_Total,
    required this.Credito_Tipo,
    required this.Credito_Meses,
    required this.Token});

  Map<String, String> getParams()
  {
    Map<String, String> queryParams = {
      'ClienteDocId': ClienteDocId,
      'ClientePNombre': ClientePNombre,
      'ClientePApellido': ClientePApellido,
      'ClienteEmail': ClienteEmail,
      'ClienteIP': ClienteIP,
      'EnvioDireccion': EnvioDireccion,
      'Valor_Base0': Valor_Base0.toStringAsFixed(2),
      'Valor_BaseImp': Valor_BaseImp.toStringAsFixed(2),
      'Valor_IVA': Valor_IVA.toStringAsFixed(2),
      'Valor_Total': Valor_Total.toStringAsFixed(2),
      'Credito_Tipo': Credito_Tipo.toString(),
      'Credito_Meses': Credito_Meses.toString(),
      'Token': Token.toString()
    };
    return queryParams;
  }
}
