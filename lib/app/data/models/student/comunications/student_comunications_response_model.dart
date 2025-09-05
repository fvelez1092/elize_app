import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/models/global/enum_prioridad_comunicacion.dart';

class StudentComunicationResponse {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<StudentComunication>? datos;
  bool verNotas;
  bool? showButtonCreateComunication;

  StudentComunicationResponse({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.showButtonCreateComunication,
  });

  factory StudentComunicationResponse.fromJson(Map<String, dynamic> json) =>
      StudentComunicationResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? []
            : List<StudentComunication>.from(
                json["datos"].map((x) => StudentComunication.fromJson(x)),
              ),
        verNotas: json["ver_notas"] ?? false,
        showButtonCreateComunication: json["show_button_create_comunication"],
      );
}

class StudentComunication {
  StudentComunication({
    this.id,
    this.asunto,
    this.emisor,
    this.tipoComunicacion,
    this.detalle,
    this.fechaComunicacion,
    this.prioridadComunicacion,
    this.visto,
    this.respuesta,
    this.idEmisor,
    this.enviarRespuesta,
    this.fechaCaducidad,
    this.tieneArchivos,
    this.archivos,
  });

  int? id;
  int? idEmisor;
  String? asunto;
  String? emisor;
  String? tipoComunicacion;
  String? detalle;
  DateTime? fechaComunicacion;
  PrioridadComunicacion? prioridadComunicacion;
  bool? visto;
  List<MyFiles>? archivos;
  bool? tieneArchivos;


  bool? respuesta;
  bool? enviarRespuesta;
  DateTime? fechaCaducidad;

  factory StudentComunication.fromJson(Map<String, dynamic> json) =>
      StudentComunication(
        id: json["id"],
        idEmisor: json["idemisor"],
        asunto: json["asunto"],
        emisor: json["emisor"],
        tipoComunicacion: json["tipo_comunicacion"],
        detalle: json["detalle"],
        fechaComunicacion: json["fecha_comunicacion"] == null
            ? null
            : DateTime.parse(json["fecha_comunicacion"]),
        prioridadComunicacion: json["prioridad_comunicacion"] != null
            ? prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!
            : null,
        visto: json["visto"] ?? false,
        tieneArchivos: (json["tiene_archivos"] as bool?) ?? false,
        archivos: json["archivos"] == null
            ? []
            : List<MyFiles>.from(
                json["archivos"].map((x) => MyFiles.fromJson(x)),
              ),
        respuesta: json["respuesta"] ?? false,
        enviarRespuesta: json["enviarRespuesta"],
        fechaCaducidad: json["fechaCaducidad"] != null
            ? DateTime.tryParse(json["fechaCaducidad"])
            : null,
      );
}
