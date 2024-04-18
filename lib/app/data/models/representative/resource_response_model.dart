import 'package:elize/app/data/models/representative/activitie_response_model.dart';

class ResourseResponse {
  ResourseResponse({
    required this.ok,
    this.exit,
    required this.observacion,
    required this.datos,
    required this.clase,
    required this.verNotas,
  });

  bool ok;
  bool? exit;
  dynamic observacion;
  List<Resource>? datos;
  String? clase;
  bool? verNotas;

  factory ResourseResponse.fromJson(Map<String, dynamic> json) => ResourseResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] != null ? List<Resource>.from(json["datos"].map((x) => Resource.fromJson(x))) : null,
        clase: json["clase"],
        verNotas: json["ver_notas"],
      );
}

class Resource {
  Resource({
    required this.id,
    required this.nombre,
    required this.idclase,
    required this.clase,
    required this.parcial,
    required this.aliasParcial,
    required this.modalidadDetalle,
    required this.detalles,
    required this.archivos,
    required this.docente,
    required this.cursoParalelo,
    required this.creado,
  });

  int id;
  String nombre;
  int idclase;
  String clase;
  String parcial;
  String? aliasParcial;
  String? modalidadDetalle;
  String? detalles;
  List<MyFiles>? archivos;
  String docente;
  String cursoParalelo;
  String creado;

  factory Resource.fromJson(Map<String, dynamic> json) => Resource(
        id: json["id"],
        nombre: json["nombre"],
        idclase: json["idclase"],
        clase: json["clase"],
        parcial: json["parcial"],
        aliasParcial: json["alias_parcial"],
        modalidadDetalle: json["modalidad_detalle"],
        detalles: json["detalles"],
        archivos:
            json["archivos"] != null ? List<MyFiles>.from(json["archivos"].map((x) => MyFiles.fromJson(x))) : null,
        docente: json["docente"],
        cursoParalelo: json["curso_paralelo"],
        creado: json["creado"],
      );
}
