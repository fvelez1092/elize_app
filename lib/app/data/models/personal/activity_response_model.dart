// To parse this JSON data, do
//
//     final personalActivitieResponseModel = personalActivitieResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/representative/activitie_response_model.dart';

ActivityResponseModel personalActivitieResponseModelFromJson(String str) =>
    ActivityResponseModel.fromJson(json.decode(str));

// String personalActivitieResponseModelToJson(ActivitieResponseModel data) => json.encode(data.toJson());

class ActivityResponseModel {
  bool? ok;
  dynamic observacion;
  List<Activity>? datos;
  bool? verNotas;
  bool? exit;

  ActivityResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory ActivityResponseModel.fromJson(Map<String, dynamic> json) => ActivityResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? [] : List<Activity>.from(json["datos"]!.map((x) => Activity.fromJson(x))),
        verNotas: json["ver_notas"],
        exit: json["exit"],
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     "observacion": observacion,
  //     "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //     "ver_notas": verNotas,
  // };
}

class Activity {
  int? id;
  int? idperiodo;
  int? idparcial;
  String? parcial;
  int? idclase;
  String? clase;
  int? idcursoparalelo;
  String? curso;
  String? paralelo;
  String? cursoParalelo;
  String? seccion;
  String? especialidad;
  List<EstudianteTarget>? estudiantes;
  int? iddocentePersona;
  String? docente;
  int? idparametroCalificacion;
  String? parametroCalificacion;
  String? color;
  int? ordenParametroCalificacion;
  bool? tareas;
  int? idmodoCalificacion;
  String? modoCalificacion;
  bool? mostrarAgenda;
  bool? comunicar;
  DateTime? fechaComunicacion;
  bool? comunicado;
  bool entregar;
  DateTime? fechaEntrega;
  bool? entregado;
  String? nombre;
  String? alias;
  MyFiles? instruccionesArchivo;
  String? instrucciones;
  bool calificable;
  bool? mostrarCalificacion;
  bool archivos;
  bool comentarios;
  bool programar;
  DateTime? fechaProgramacion;
  bool? programado;
  DateTime? fechaCreacion;
  dynamic fechaActualizacion;
  String? creado;
  dynamic modificado;
  bool? estado;
  int? idactividadesestudiantestipo;
  dynamic estudiantesActividad;
  String? totalComentarios;
  String? totalArchivos;
  String? totalEntregas;
  String? totalCorrecciones;
  DateTime? fechaActual;
  bool isActive;
  bool establecerFechaEntrega;

  Activity({
    this.id,
    this.idperiodo,
    this.idparcial,
    this.parcial,
    this.idclase,
    this.clase,
    this.idcursoparalelo,
    this.curso,
    this.paralelo,
    this.cursoParalelo,
    this.seccion,
    this.especialidad,
    this.estudiantes,
    this.iddocentePersona,
    this.docente,
    this.idparametroCalificacion,
    this.parametroCalificacion,
    this.color,
    this.ordenParametroCalificacion,
    this.tareas,
    this.idmodoCalificacion,
    this.modoCalificacion,
    this.mostrarAgenda,
    this.comunicar,
    this.fechaComunicacion,
    this.comunicado,
    this.entregar = false,
    this.fechaEntrega,
    this.entregado,
    this.nombre,
    this.alias,
    this.instruccionesArchivo,
    this.instrucciones,
    required this.calificable,
    this.mostrarCalificacion,
    required this.archivos,
    required this.comentarios,
    required this.programar,
    this.fechaProgramacion,
    this.programado,
    this.fechaCreacion,
    this.fechaActualizacion,
    this.creado,
    this.modificado,
    this.estado,
    this.idactividadesestudiantestipo,
    this.estudiantesActividad,
    this.totalComentarios,
    this.totalArchivos,
    this.totalEntregas,
    this.totalCorrecciones,
    this.fechaActual,
    this.isActive = false,
    this.establecerFechaEntrega = false,
  });

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
      id: json["id"],
      idperiodo: json["idperiodo"],
      idparcial: json["idparcial"],
      parcial: json["parcial"],
      idclase: json["idclase"],
      clase: json["clase"],
      idcursoparalelo: json["idcursoparalelo"],
      curso: json["curso"],
      paralelo: json["paralelo"],
      cursoParalelo: json["curso_paralelo"],
      seccion: json["seccion"],
      especialidad: json["especialidad"],
      estudiantes: json["estudiantes"] == null
          ? []
          : List<EstudianteTarget>.from(json["estudiantes"]!.map((x) => EstudianteTarget.fromJson(x))),
      iddocentePersona: json["iddocente_persona"],
      docente: json["docente"],
      idparametroCalificacion: json["idparametro_calificacion"],
      parametroCalificacion: json["parametro_calificacion"],
      color: json["color"],
      ordenParametroCalificacion: json["orden_parametro_calificacion"],
      tareas: json["tareas"],
      idmodoCalificacion: json["idmodo_calificacion"],
      modoCalificacion: json["modo_calificacion"],
      mostrarAgenda: json["mostrar_agenda"],
      comunicar: json["comunicar"],
      fechaComunicacion: json["fecha_comunicacion"] == null ? null : DateTime.parse(json["fecha_comunicacion"]),
      comunicado: json["comunicado"],
      entregar: json["entregar"] ?? false,
      fechaEntrega: json["fecha_entrega"] == null ? null : DateTime.parse(json["fecha_entrega"]),
      entregado: json["entregado"],
      nombre: json["nombre"] ?? "sin nombre",
      alias: json["alias"],
      instruccionesArchivo:
          json["instrucciones_archivo"] != null ? MyFiles.fromJson(jsonDecode(json["instrucciones_archivo"])) : null,
      instrucciones: json["instrucciones"],
      calificable: json["calificable"] ?? false,
      mostrarCalificacion: json["mostrar_calificacion"],
      archivos: json["archivos"] ?? false,
      comentarios: json["comentarios"] ?? false,
      programar: json["programar"] ?? false,
      fechaProgramacion: json["fecha_programacion"] == null ? null : DateTime.parse(json["fecha_programacion"]),
      programado: json["programado"],
      fechaCreacion: json["fecha_creacion"] == null ? null : DateTime.parse(json["fecha_creacion"]),
      fechaActualizacion: json["fecha_actualizacion"],
      creado: json["creado"],
      modificado: json["modificado"],
      estado: json["estado"],
      idactividadesestudiantestipo: json["idactividadesestudiantestipo"],
      estudiantesActividad: json["estudiantes_actividad"],
      totalComentarios: json["total_comentarios"],
      totalArchivos: json["total_archivos"],
      totalEntregas: json["total_entregas"],
      totalCorrecciones: json["total_correcciones"],
      fechaActual: json["fecha_actual"] == null ? null : DateTime.parse(json["fecha_actual"]),
      // ESTA ACTIVA SI LA FECHA DE ENTREGA ESTA DESPUES A LA FECHA ACTUAL
      isActive: json["activa"] ?? false);

  // Map<String, dynamic> toJson() => {
  //     "id": id,
  //     "idperiodo": idperiodo,
  //     "idparcial": idparcial,
  //     "parcial": parcial,
  //     "idclase": idclase,
  //     "clase": clase,
  //     "idcursoparalelo": idcursoparalelo,
  //     "curso": curso,
  //     "paralelo": paralelo,
  //     "seccion": seccion,
  //     "especialidad": especialidad,
  //     "estudiantes": estudiantes == null ? [] : List<dynamic>.from(estudiantes!.map((x) => x)),
  //     "iddocente_persona": iddocentePersona,
  //     "docente": docente,
  //     "idparametro_calificacion": idparametroCalificacion,
  //     "parametro_calificacion": parametroCalificacion,
  //     "color": color,
  //     "orden_parametro_calificacion": ordenParametroCalificacion,
  //     "tareas": tareas,
  //     "idmodo_calificacion": idmodoCalificacion,
  //     "modo_calificacion": modoCalificacion,
  //     "mostrar_agenda": mostrarAgenda,
  //     "comunicar": comunicar,
  //     "fecha_comunicacion": fechaComunicacion?.toIso8601String(),
  //     "comunicado": comunicado,
  //     "entregar": entregar,
  //     "fecha_entrega": fechaEntrega?.toIso8601String(),
  //     "entregado": entregado,
  //     "nombre": nombre,
  //     "alias": alias,
  //     "instrucciones_archivo": instruccionesArchivo,
  //     "instrucciones": instrucciones,
  //     "calificable": calificable,
  //     "mostrar_calificacion": mostrarCalificacion,
  //     "archivos": archivos,
  //     "comentarios": comentarios,
  //     "programar": programar,
  //     "fecha_programacion": fechaProgramacion,
  //     "programado": programado,
  //     "fecha_creacion": fechaCreacion?.toIso8601String(),
  //     "fecha_actualizacion": fechaActualizacion,
  //     "creado": creado,
  //     "modificado": modificado,
  //     "estado": estado,
  //     "idactividadesestudiantestipo": idactividadesestudiantestipo,
  //     "estudiantes_actividad": estudiantesActividad,
  //     "total_comentarios": totalComentarios,
  //     "total_archivos": totalArchivos,
  //     "total_entregas": totalEntregas,
  //     "total_correcciones": totalCorrecciones,
  //     "fecha_actual": fechaActual?.toIso8601String(),
  // };
}

class EstudianteTarget {
  int? id;
  // String? foto;
  String? estudiante;
  String? cursoParalelo;
  String? url;

  EstudianteTarget({
    this.id,
    // this.foto,
    this.estudiante,
    this.cursoParalelo,
    this.url,
  });

  factory EstudianteTarget.fromJson(Map<String, dynamic> json) => EstudianteTarget(
        id: json["id"] != null
            ?
            // si es String lo convierte a int
            json["id"] is String
                ? int.parse(json["id"])
                : json["id"]
            : null,
        // foto: json["foto"],
        estudiante: json["estudiante"],
        cursoParalelo: json["curso_paralelo"],
        url: json["url"],
      );

  // Map<String, dynamic> toJson() => {
  //     "id": id,
  //     "foto": foto,
  //     "estudiante": estudiante,
  //     "curso_paralelo": cursoParalelo,
  //     "url": url,
  // };
}
