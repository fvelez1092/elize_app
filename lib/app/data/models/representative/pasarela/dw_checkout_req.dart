import 'package:elize/app/data/models/representative/collecting_response_model.dart';

class DWCheckOutReq {
  String ClienteDocId;
  String ClientePNombre;
  String ClientePApellido;
  String apellidoPaterno;
  String apellidoMaterno;
  String ClienteEmail;
  String ClienteIP;
  String EnvioDireccion;
  double Valor_Base0;
  double Valor_BaseImp;
  double Valor_IVA;
  double Valor_Total;
  int Credito_Tipo;
  int Credito_Meses;
  List<Producto> productos;

  DWCheckOutReq({
    required this.ClienteDocId,
    required this.ClientePNombre,
    this.ClientePApellido = "",
     this.apellidoPaterno= "",
     this.apellidoMaterno = "",	
    required this.ClienteEmail,
    required this.ClienteIP,
    required this.EnvioDireccion,
    required this.Valor_Base0,
    required this.Valor_BaseImp,
    required this.Valor_IVA,
    required this.Valor_Total,
    required this.Credito_Tipo,
    required this.Credito_Meses,
    this.productos  = const [],
  });

  Map<String, dynamic> getParams() {
    Map<String, dynamic> queryParams = {
      'nombres': ClientePNombre,
      'identificacion': ClienteDocId,
      'apellidoPaterno': apellidoPaterno,
      'apellidoMaterno': apellidoMaterno,
      'correo': ClienteEmail,
      'ip': ClienteIP,
      'direccion': EnvioDireccion,
      // 'Valor_Base0': Valor_Base0.toStringAsFixed(2),
      // 'Valor_BaseImp': Valor_BaseImp.toStringAsFixed(2),
      // 'Valor_IVA': Valor_IVA.toStringAsFixed(2),
      // 'Valor_Total': Valor_Total.toStringAsFixed(2),
      // 'Credito_Tipo': Credito_Tipo.toString(),
      // 'Credito_Meses': Credito_Meses.toString(),
      'productos': productos
    };
    return queryParams;
  }
}
