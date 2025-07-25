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
        idactividad: json["idactividad"],
        nombre: MyFiles.getStringFromDynamic(json["nombre"]),
        idclase: json["idclase"],
        clase: MyFiles.getStringFromDynamic(json["clase"]),
        docente: MyFiles.getStringFromDynamic(json["docente"]),
        cursoParalelo: MyFiles.getStringFromDynamic(json["curso_paralelo"]),
        parametroCalificacion: MyFiles.getStringFromDynamic(json["parametro_calificacion"]),
        color: MyFiles.getStringFromDynamic(json["color"]),
        alias: MyFiles.getStringFromDynamic(json["alias"]),
        idparcial: json["idparcial"],
        parcial: MyFiles.getStringFromDynamic(json["parcial"]),
        comentarios: json["comentarios"],
        archivos: json["archivos"],
        instrucciones: MyFiles.getStringFromDynamic(json["instrucciones"]),
        instruccionesArchivo: json["instrucciones_archivo"] == null ||
                json["instrucciones_archivo"] == ""
            ? null
            : List<MyFiles>.from(
                json["instrucciones_archivo"].map((x) => MyFiles.fromJson(x)),
              ),
        observacion: MyFiles.getStringFromDynamic(json["observacion"]),
        fechaCreacion: json["fecha_creacion"] != null
            ? DateTime.parse(json["fecha_creacion"])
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
        calificable: json["calificable"],
        calificado: json["calificado"],
        mostrarCalificacion: json["mostrar_calificacion"],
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
        entregar: json["entregar"],
        entregado: json["entregado"],
        calificar: json["calificar"],
        fechaEntrega: DateTime.parse(json["fecha_entrega"]),
        fechaSubir: json["fecha_subir"],
        fechaActual: json["fecha_actual"] == null
            ? DateTime.now()
            : DateTime.parse(json["fecha_actual"]),
        fechaDeberExtendido: json["fecha_deber_extendido"] != null
            ? DateTime.parse(json["fecha_deber_extendido"])
            : null,
        habilitarDeber: json["habilitar_deber"],
        habilitarPlazoExtendido: json["habilitar_plazo_extendido"],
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
        fechaComentarioSubidaModificacion: List<String>.from(
            json["fecha_comentario_subida_modificacion"].map((x) => x)),
        fechaArchivoSubida: json["fecha_archivo_subida"],
        fechaArchivoSubidaModificacion: List<String>.from(
            json["fecha_archivo_subida_modificacion"].map((x) => x)),
        comentarioEntregado: json["comentario_entregado"],
        archivoEntregado: json["archivo_entregado"],
        correccion: json["correccion"],
        fechaArchivoCorreccion: json["fecha_archivo_correccion"],
        comentario: MyFiles.getStringFromDynamic(json["comentario"]),
        archivo: json["archivo"] != null && json["archivo"].isNotEmpty
            ? List<MyFiles>.from(
                json["archivo"].map((x) => MyFiles.fromJson(x)))
            : [],
      );
}

List<MyFiles> filesFromJson(Map<String, dynamic> json) =>
    List<MyFiles>.from(json.values.map((x) => MyFiles.fromJson(x)));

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
        nombre: MyFiles.getStringFromDynamic(json["nombre"]),
        nuevoNombre: MyFiles.getStringFromDynamic(json["nuevo_nombre"]),
        path: MyFiles.getStringFromDynamic(json["path"]),
        correccion: json["correccion"],
        comentario: MyFiles.getStringFromDynamic(json["comentario"]),
        size: json["size"] ?? json["tamano"] ?? 0,
      );

  static String getStringFromDynamic(dynamic value) {
    if (value == null) return "";
    if (value is String) {
      return value;
    } else if (value is int) {
      return value.toString();
    } else {
      return "";
    }
  }
// IMPORTANTE PARA QUE HAGA EL POST
  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "path": path,
        "eliminado": eliminado,
        "size": size,
      };
}
