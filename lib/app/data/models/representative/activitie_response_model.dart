import 'package:elize/app/data/models/global/my_files.dart';

class ActivitieResponse {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<Activitie>? datos;
  bool verNotas;

  ActivitieResponse({
    required this.ok,
    this.exit,
    this.observacion,
    required this.datos,
    required this.verNotas,
  });

  factory ActivitieResponse.fromJson(Map<String, dynamic> json) =>
      ActivitieResponse(
        ok: json["ok"],
        exit: json["exit"],
        observacion: json["observacion"],
        datos: json["datos"] == null
            ? null
            : List<Activitie>.from(
                json["datos"].map((x) => Activitie.fromJson(x))),
        verNotas: json["ver_notas"] ?? false,
      );
}

class Activitie {
  DetalleMesaTrabajo detalleMesaTrabajo;
  DetalleActividad detalleActividad;
  DetalleCalificacion detalleCalificacion;
  DetalleEntrega detalleEntrega;
  bool finalizado = false;

  Activitie({
    required this.detalleMesaTrabajo,
    required this.detalleActividad,
    required this.detalleCalificacion,
    required this.detalleEntrega,
  });

  factory Activitie.fromJson(Map<String, dynamic> json) => Activitie(
        detalleMesaTrabajo:
            DetalleMesaTrabajo.fromJson(json["detalleMesaTrabajo"]),
        detalleActividad: DetalleActividad.fromJson(json["detalleActividad"]),
        detalleCalificacion:
            DetalleCalificacion.fromJson(json["detalleCalificacion"]),
        detalleEntrega: DetalleEntrega.fromJson(json["detalleEntrega"]),
      );
}

class DetalleActividad {
  int idactividad;
  String nombre;
  int idclase;
  String clase;
  String docente;
  String cursoParalelo;
  String parametroCalificacion;
  String color;
  String alias;
  int idparcial;
  String parcial;
  bool comentarios;
  bool archivos;
  String instrucciones;
  List<MyFiles>? instruccionesArchivo;
  String? observacion;
  DateTime? fechaCreacion;

  DetalleActividad({
    required this.idactividad,
    required this.nombre,
    required this.idclase,
    required this.clase,
    required this.docente,
    required this.cursoParalelo,
    required this.parametroCalificacion,
    required this.color,
    required this.alias,
    required this.idparcial,
    required this.parcial,
    required this.comentarios,
    required this.archivos,
    required this.instrucciones,
    this.instruccionesArchivo,
    required this.observacion,
    required this.fechaCreacion,
  });

  factory DetalleActividad.fromJson(Map<String, dynamic> json) =>
      DetalleActividad(
        idactividad: _intFromJson(json["idactividad"]),
        nombre: MyFiles.getStringFromDynamic(json["nombre"]),
        idclase: _intFromJson(json["idclase"]),
        clase: MyFiles.getStringFromDynamic(json["clase"]),
        docente: MyFiles.getStringFromDynamic(json["docente"]),
        cursoParalelo: MyFiles.getStringFromDynamic(json["curso_paralelo"]),
        parametroCalificacion: MyFiles.getStringFromDynamic(json["parametro_calificacion"]),
        color: MyFiles.getStringFromDynamic(json["color"]),
        alias: MyFiles.getStringFromDynamic(json["alias"]),
        idparcial: _intFromJson(json["idparcial"]),
        parcial: MyFiles.getStringFromDynamic(json["parcial"]),
        comentarios: json["comentarios"] == true,
        archivos: json["archivos"] == true,
        instrucciones: MyFiles.getStringFromDynamic(json["instrucciones"]),
        instruccionesArchivo:
            MyFiles.listFromJson(json["instrucciones_archivo"]),
        observacion: MyFiles.getStringFromDynamic(json["observacion"]),
        fechaCreacion: json["fecha_creacion"] != null
            ? DateTime.tryParse(json["fecha_creacion"].toString())
            : null,
      );
}

class DetalleCalificacion {
  bool calificable;
  bool calificado;
  bool mostrarCalificacion;
  dynamic calificacion;
  String? modoCalificacion;

  DetalleCalificacion({
    required this.calificable,
    required this.calificado,
    required this.mostrarCalificacion,
    required this.calificacion,
    required this.modoCalificacion,
  });

  factory DetalleCalificacion.fromJson(Map<String, dynamic> json) =>
      DetalleCalificacion(
        calificable: json["calificable"] == true,
        calificado: json["calificado"] == true,
        mostrarCalificacion: json["mostrar_calificacion"] == true,
        calificacion: json["calificacion"],
        modoCalificacion: MyFiles.getStringFromDynamic(json["modo_calificacion"]),
      );
}

class DetalleEntrega {
  bool entregar;
  bool entregado;
  bool calificar;
  DateTime fechaEntrega;
  bool fechaSubir;
  DateTime fechaActual;
  DateTime? fechaDeberExtendido;
  bool habilitarDeber;
  bool habilitarPlazoExtendido;

  DetalleEntrega({
    required this.entregar,
    required this.entregado,
    required this.calificar,
    required this.fechaEntrega,
    required this.fechaSubir,
    required this.fechaActual,
    this.fechaDeberExtendido,
    required this.habilitarDeber,
    required this.habilitarPlazoExtendido,
  });

  factory DetalleEntrega.fromJson(Map<String, dynamic> json) => DetalleEntrega(
        entregar: json["entregar"] == true,
        entregado: json["entregado"] == true,
        calificar: json["calificar"] == true,
        fechaEntrega: DateTime.tryParse(json["fecha_entrega"]?.toString() ?? "") ?? DateTime.now(),
        fechaSubir: json["fecha_subir"] == true,
        fechaActual: json["fecha_actual"] == null
            ? DateTime.now()
            : DateTime.parse(json["fecha_actual"]),
        fechaDeberExtendido: json["fecha_deber_extendido"] != null
            ? DateTime.tryParse(json["fecha_deber_extendido"].toString())
            : null,
        habilitarDeber: json["habilitar_deber"] == true,
        habilitarPlazoExtendido: json["habilitar_plazo_extendido"] == true,
      );

  
}

class DetalleMesaTrabajo {
  dynamic fechaDeberCalificado;
  dynamic fechaDeberModificado;
  dynamic fechaComentarioSubida;
  List<String> fechaComentarioSubidaModificacion;
  dynamic fechaArchivoSubida;
  List<String> fechaArchivoSubidaModificacion;
  bool comentarioEntregado;
  bool archivoEntregado;
  dynamic correccion;
  dynamic fechaArchivoCorreccion;
  String? comentario;
  List<MyFiles> archivo;

  DetalleMesaTrabajo({
    this.fechaDeberCalificado,
    this.fechaDeberModificado,
    this.fechaComentarioSubida,
    required this.fechaComentarioSubidaModificacion,
    this.fechaArchivoSubida,
    required this.fechaArchivoSubidaModificacion,
    required this.comentarioEntregado,
    required this.archivoEntregado,
    this.correccion,
    this.fechaArchivoCorreccion,
    required this.comentario,
    required this.archivo,
  });



  factory DetalleMesaTrabajo.fromJson(Map<String, dynamic> json) =>
      DetalleMesaTrabajo(
        fechaDeberCalificado: json["fecha_deber_calificado"],
        fechaDeberModificado: json["fecha_deber_modificado"],
        fechaComentarioSubida: json["fecha_comentario_subida"],
        fechaComentarioSubidaModificacion:
            _stringListFromJson(json["fecha_comentario_subida_modificacion"]),
        fechaArchivoSubida: json["fecha_archivo_subida"],
        fechaArchivoSubidaModificacion:
            _stringListFromJson(json["fecha_archivo_subida_modificacion"]),
        comentarioEntregado: json["comentario_entregado"] == true,
        archivoEntregado: json["archivo_entregado"] == true,
        correccion: json["correccion"],
        fechaArchivoCorreccion: json["fecha_archivo_correccion"],
        comentario: MyFiles.getStringFromDynamic(json["comentario"]),
        archivo: MyFiles.listFromJson(json["archivo"]),
      );
}

List<String> _stringListFromJson(dynamic value) => value is List
    ? value.map((item) => item.toString()).toList()
    : <String>[];

int _intFromJson(dynamic value) =>
    value is int ? value : int.tryParse(value?.toString() ?? '') ?? 0;

List<MyFiles> filesFromJson(Map<String, dynamic> json) =>
    List<MyFiles>.from(json.values.map((x) => MyFiles.fromJson(x)));


