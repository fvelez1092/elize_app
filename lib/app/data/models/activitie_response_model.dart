// To parse this JSON data, do
//
//     final activitieResponse = activitieResponseFromJson(jsonString);

import 'dart:convert';

ActivitieResponse activitieResponseFromJson(String str) =>
    ActivitieResponse.fromJson(json.decode(str));

String activitieResponseToJson(ActivitieResponse data) =>
    json.encode(data.toJson());

class ActivitieResponse {
  ActivitieResponse({
    required this.ok,
    required this.observacion,
    required this.datos,
    required this.verNotas,
  });

  bool ok;
  dynamic observacion;
  List<Activitie> datos;
  bool verNotas;

  factory ActivitieResponse.fromJson(Map<String, dynamic> json) =>
      ActivitieResponse(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: List<Activitie>.from(
            json["datos"].map((x) => Activitie.fromJson(x))),
        verNotas: json["ver_notas"],
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": List<dynamic>.from(datos.map((x) => x.toJson())),
        "ver_notas": verNotas,
      };
}

class Activitie {
  Activitie({
    required this.aulaVirtual,
    required this.detalle,
    required this.calificacion,
    required this.fechaEntrega,
  });

  AulaVirtual aulaVirtual;
  Detalle detalle;
  Calificacion calificacion;
  FechaEntrega fechaEntrega;

  factory Activitie.fromJson(Map<String, dynamic> json) => Activitie(
        aulaVirtual: AulaVirtual.fromJson(json["aula_virtual"]),
        detalle: Detalle.fromJson(json["detalle"]),
        calificacion: Calificacion.fromJson(json["calificacion"]),
        fechaEntrega: FechaEntrega.fromJson(json["fecha_entrega"]),
      );

  Map<String, dynamic> toJson() => {
        "aula_virtual": aulaVirtual.toJson(),
        "detalle": detalle.toJson(),
        "calificacion": calificacion.toJson(),
        "fecha_entrega": fechaEntrega.toJson(),
      };
}

class AulaVirtual {
  AulaVirtual({
    required this.fechaDeberCalificado,
    required this.fechaDeberModificado,
    required this.botonTrabajar,
    required this.entregado,
    required this.calificado,
    required this.fechaComentarioSubida,
    required this.fechaComentarioSubidaModificacion,
    required this.fechaArchivoSubida,
    required this.fechaArchivoSubidaModificacion,
    required this.comentarioEntregado,
    required this.archivoEntregado,
    required this.habilitarDeber,
    required this.habilitarPlazoExtendido,
    this.fechaDeberExtendido,
    required this.correccion,
    required this.fechaArchivoCorreccion,
  });

  String fechaDeberCalificado;
  String fechaDeberModificado;
  bool botonTrabajar;
  bool entregado;
  bool calificado;
  String fechaComentarioSubida;
  List<String> fechaComentarioSubidaModificacion;
  String fechaArchivoSubida;
  List<String> fechaArchivoSubidaModificacion;
  bool comentarioEntregado;
  bool archivoEntregado;
  bool habilitarDeber;
  bool habilitarPlazoExtendido;
  DateTime? fechaDeberExtendido;
  int correccion;
  String fechaArchivoCorreccion;

  factory AulaVirtual.fromJson(Map<String, dynamic> json) {

    return AulaVirtual(
        fechaDeberCalificado: json["fecha_deber_calificado"],
        fechaDeberModificado: json["fecha_deber_modificado"],
        botonTrabajar: json["botonTrabajar"],
        entregado: json["entregado"],
        calificado: json["calificado"],
        fechaComentarioSubida: json["fecha_comentario_subida"],
        fechaComentarioSubidaModificacion:
            json["fecha_comentario_subida_modificacion"].toString().isNotEmpty
                ? List<String>.from(
                    json["fecha_comentario_subida_modificacion"]
                        .toString()
                        .substring(
                            1,
                            json["fecha_comentario_subida_modificacion"]
                                    .toString()
                                    .length -
                                1)
                        .split(",")
                        // .map((x) => DateTime.parse(
                        //       x,
                        //     )),
                  )
                : [],
        fechaArchivoSubida: json["fecha_archivo_subida"],
        fechaArchivoSubidaModificacion:
            json["fecha_archivo_subida_modificacion"].toString().isNotEmpty
            ? List<String>.from(
                json["fecha_archivo_subida_modificacion"]
                    .toString()
                    .substring(
                        1,
                        json["fecha_archivo_subida_modificacion"]
                                .toString()
                                .length -
                            1)
                    .split(","))
            : [],
        comentarioEntregado: json["comentario_entregado"],
        archivoEntregado: json["archivo_entregado"],
        habilitarDeber: json["habilitar_deber"],
        habilitarPlazoExtendido: json["habilitar_plazo_extendido"],
        fechaDeberExtendido: json["fecha_deber_extendido"].toString().isNotEmpty
            ? DateTime.parse(json["fecha_deber_extendido"])
            : null,
        correccion: json["correccion"],
        fechaArchivoCorreccion: json["fecha_archivo_correccion"],
      );
    
  }
  Map<String, dynamic> toJson() => {
        "fecha_deber_calificado": fechaDeberCalificado,
        "fecha_deber_modificado": fechaDeberModificado,
        "botonTrabajar": botonTrabajar,
        "entregado": entregado,
        "calificado": calificado,
        "fecha_comentario_subida": fechaComentarioSubida,
        "fecha_comentario_subida_modificacion":
            fechaComentarioSubidaModificacion,
        "fecha_archivo_subida": fechaArchivoSubida,
        "fecha_archivo_subida_modificacion": fechaArchivoSubidaModificacion,
        "comentario_entregado": comentarioEntregado,
        "archivo_entregado": archivoEntregado,
        "habilitar_deber": habilitarDeber,
        "habilitar_plazo_extendido": habilitarPlazoExtendido,
        "fecha_deber_extendido": fechaDeberExtendido,
        "correccion": correccion,
        "fecha_archivo_correccion": fechaArchivoCorreccion,
      };
}

class Calificacion {
  Calificacion({
    required this.calificable,
    required this.mostrarCalificacion,
    required this.calificacion,
    required this.modoCalificacion,
    required this.entregado,
  });

  bool calificable;
  bool mostrarCalificacion;
  dynamic calificacion;
  String? modoCalificacion;
  dynamic entregado;

  factory Calificacion.fromJson(Map<String, dynamic> json) => Calificacion(
        calificable: json["calificable"],
        mostrarCalificacion: json["mostrar_calificacion"],
        calificacion: json["calificacion"],
        modoCalificacion: json["modo_calificacion"],
        entregado: json["entregado"],
      );

  Map<String, dynamic> toJson() => {
        "calificable": calificable,
        "mostrar_calificacion": mostrarCalificacion,
        "calificacion": calificacion,
        "modo_calificacion": modoCalificacion,
        "entregado": entregado,
      };
}

class Detalle {
  Detalle({
    required this.clase,
    required this.idclase,
    required this.docente,
    required this.cursoParalelo,
    required this.color,
    required this.nombre,
    required this.alias,
    required this.parametroCalificacion,
    required this.parcial,
    required this.idactividad,
    required this.idparcial,
    required this.comentarios,
    required this.comentario,
    required this.archivos,
    required this.archivo,
    required this.instrucciones,
    required this.instruccionesArchivo,
    required this.observacion,
  });

  String clase;
  int idclase;
  String docente;
  String cursoParalelo;
  String color;
  String nombre;
  String alias;
  String parametroCalificacion;
  String parcial;
  int idactividad;
  int idparcial;
  bool comentarios;
  String comentario;
  bool archivos;
  List<MyFiles>? archivo;
  String instrucciones;
  dynamic instruccionesArchivo;
  String observacion;

  factory Detalle.fromJson(Map<String, dynamic> json) => Detalle(
        clase: json["clase"],
        idclase: json["idclase"],
        docente: json["docente"],
        cursoParalelo: json["curso_paralelo"],
        color: json["color"],
        nombre: json["nombre"],
        alias: json["alias"],
        parametroCalificacion: json["parametro_calificacion"],
        parcial: json["parcial"],
        idactividad: json["idactividad"],
        idparcial: json["idparcial"],
        comentarios: json["comentarios"],
        comentario: json["comentario"],
        archivos: json["archivos"],
        archivo: json["archivos"] && json["archivo"].isNotEmpty
            ?
            // List<myfiles>.from(
            //   jsonDecode(json["archivo"]).map((x) => myfiles.fromJson(x)))
            // list<map> to list<myfiles>
            filesFromJson(json["archivo"])
            : [],
        instrucciones: json["instrucciones"],
        instruccionesArchivo: json["instrucciones_archivo"] == null
            ? null
            : jsonDecode(json["instrucciones_archivo"]),
        observacion: json["observacion"],
      );

  Map<String, dynamic> toJson() => {
        "clase": clase,
        "idclase": idclase,
        "docente": docente,
        "curso_paralelo": cursoParalelo,
        "color": color,
        "nombre": nombre,
        "alias": alias,
        "parametro_calificacion": parametroCalificacion,
        "parcial": parcial,
        "idactividad": idactividad,
        "idparcial": idparcial,
        "comentarios": comentarios,
        "comentario": comentario,
        "archivos": archivos,
        "archivo": archivo,
        "instrucciones": instrucciones,
        "instrucciones_archivo": instruccionesArchivo,
        "observacion": observacion,
      };
}

class FechaEntrega {
  FechaEntrega({
    required this.calificar,
    required this.fechaEntrega,
    required this.fechaSubir,
    required this.fechaActual,
  });

  bool calificar;
  DateTime fechaEntrega;
  bool fechaSubir;
  DateTime fechaActual;

  factory FechaEntrega.fromJson(Map<String, dynamic> json) => FechaEntrega(
        calificar: json["calificar"],
        fechaEntrega: DateTime.parse(json["fecha_entrega"]),
        fechaSubir: json["fecha_subir"],
        fechaActual: DateTime.parse(json["fecha_actual"]),
      );

  Map<String, dynamic> toJson() => {
        "calificar": calificar,
        "fecha_entrega": fechaEntrega.toIso8601String(),
        "fecha_subir": fechaSubir,
        "fecha_actual": fechaActual.toIso8601String(),
      };
}

List<MyFiles> filesFromJson(String str) =>
    List<MyFiles>.from(json.decode(str).map((x) => MyFiles.fromJson(x)));

class MyFiles {
  MyFiles({
    required this.nombre,
    required this.nuevoNombre,
    required this.path,
    this.correccion,
    this.comentario,
    required this.size,
  });

  String nombre;
  String nuevoNombre;
  String path;
  int? correccion;
  String? comentario;
  bool eliminado = false;
  int size;

  factory MyFiles.fromJson(Map<String, dynamic> json) => MyFiles(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"] ?? "",
        path: json["path"],
        correccion: json["correccion"],
        comentario: json["comentario"],
        size: json["size"] ?? json["tamano"],
      );

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "path": path,
        "eliminado": eliminado,
        "size": size,
      };
}
