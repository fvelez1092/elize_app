// To parse this JSON data, do
//
//     final parti = partiFromJson(jsonString);

class PartialCurseResponseModel {
  bool? ok;
  // List<PartialCurse>? datos;
  String? observacion;
  bool? exit;
  PartialCurse? datos;

  PartialCurseResponseModel({
    this.ok,
    this.observacion,
    this.exit,
    this.datos,
  });

  factory PartialCurseResponseModel.fromJson(Map<String, dynamic> json) => PartialCurseResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        exit: json["exit"],
        // datos: json["datos"] == null ? [] : List<PartialCurse>.from(json["datos"]!.map((x) => PartialCurse.fromJson(x))),
        datos: json["datos"] == null ? null : PartialCurse.fromJson(json["datos"][0]),
      );

  // Map<String, dynamic> toJson() => {
  //     "ok": ok,
  //     // "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //     "datos": datos == null ? null : datos!.toJson(),
  // };
}

class PartialCurse {
  List<Parcial>? parciales;
  List<Curso>? cursos;
  List<CursoParalelo>? cursosParalelos;
  List<Clase>? clases;
  List<ParametrosCalificacion>? parametrosCalificacion;
  List<ModoCalificacion>? modoCalificacion;

  PartialCurse({
    this.parciales,
    this.cursos,
    this.cursosParalelos,
    this.clases,
    this.parametrosCalificacion,
    this.modoCalificacion,
  });

  factory PartialCurse.fromJson(Map<String, dynamic> json) => PartialCurse(
        parciales:
            json["parciales"] == null ? [] : List<Parcial>.from(json["parciales"]!.map((x) => Parcial.fromJson(x))),
        cursos: json["arrCursos"] == null ? [] : List<Curso>.from(json["arrCursos"]!.map((x) => Curso.fromJson(x))),
        cursosParalelos: json["cursosParalelos"] == null
            ? []
            : List<CursoParalelo>.from(json["cursosParalelos"]!.map((x) => CursoParalelo.fromJson(x))),
        clases: json["clases"] == null ? [] : List<Clase>.from(json["clases"]!.map((x) => Clase.fromJson(x))),
        parametrosCalificacion: json["parametrosCalificacion"] == null
            ? []
            : List<ParametrosCalificacion>.from(
                json["parametrosCalificacion"]!.map((x) => ParametrosCalificacion.fromJson(x))),
        modoCalificacion: json["modoCalificacion"] == null
            ? []
            : List<ModoCalificacion>.from(json["modoCalificacion"]!.map((x) => ModoCalificacion.fromJson(x))),
      );

  // Map<String, dynamic> toJson() => {
  //       "parciales": parciales == null ? [] : List<dynamic>.from(parciales!.map((x) => x.toJson())),
  //       "arrCursos": cursos == null ? [] : List<dynamic>.from(cursos!.map((x) => x.toJson())),
  //       "cursosParalelos": cursosParalelos == null ? [] : List<dynamic>.from(cursosParalelos!.map((x) => x.toJson())),
  //       "clases": clases == null ? [] : List<dynamic>.from(clases!.map((x) => x.toJson())),
  //       "parametrosCalificacion":
  //           parametrosCalificacion == null ? [] : List<dynamic>.from(parametrosCalificacion!.map((x) => x.toJson())),
  //       "modoCalificacion":
  //           modoCalificacion == null ? [] : List<dynamic>.from(modoCalificacion!.map((x) => x.toJson())),
  //     };
}

class Curso {
  int? idCurso;
  String? nombre;
  int? orden;

  Curso({
    this.idCurso,
    this.nombre,
    this.orden,
  });

  factory Curso.fromJson(Map<String, dynamic> json) => Curso(
        idCurso: json["id"],
        nombre: json["nombre"],
        orden: json["orden"],
      );

  Map<String, dynamic> toJson() => {
        "id": idCurso,
        "nombre": nombre,
        "orden": orden,
      };
}

class Clase {
  int? idCursoParalelo;
  int? idClase;
  String? asignatura;
  String? aliasAsignatura;
  String? areaAsignatura;
  String? docente;
  dynamic descripcionClase;
  dynamic fotoClase;
  int? idModo;
  int? orden;
  bool? notasAsentadas;

  Clase({
    this.idCursoParalelo,
    this.idClase,
    this.asignatura,
    this.aliasAsignatura,
    this.areaAsignatura,
    this.docente,
    this.descripcionClase,
    this.fotoClase,
    this.idModo,
    this.orden,
    this.notasAsentadas
  });

  factory Clase.fromJson(Map<String, dynamic> json) => Clase(
        idCursoParalelo: json["idCursoParalelo"],
        idClase: json["idClase"],
        asignatura: json["asignatura"],
        aliasAsignatura: json["aliasAsignatura"],
        areaAsignatura: json["areaAsignatura"],
        docente: json["docente"],
        descripcionClase: json["descripcionClase"],
        fotoClase: json["fotoClase"],
        idModo: json["idModo"],
        orden: json["orden"],
        notasAsentadas: json["notasAsentadas"]
      );

  // Map<String, dynamic> toJson() => {
  //       "idCursoParalelo": idCursoParalelo,
  //       "idClase": idClase,
  //       "asignatura": asignatura,
  //       "aliasAsignatura": aliasAsignatura,
  //       "areaAsignatura": areaAsignatura,
  //       "docente": docente,
  //       "descripcionClase": descripcionClase,
  //       "fotoClase": fotoClase,
  //       "idModo": idModo,
  //       "orden": orden,
  //     };
}

class CursoParalelo {
  int? idCursoParalelo;
  int? idCurso;
  String? cursoParalelo;
  int? orden;
  String? tutor;
  String? inspector;
  int? idTipoCalificacion;
  String? tipoCalificacion;
  TotalesEstudiantes? totalesEstudiantes;

  CursoParalelo({
    this.idCursoParalelo,
    this.idCurso,
    this.cursoParalelo,
    this.orden,
    this.tutor,
    this.inspector,
    this.idTipoCalificacion,
    this.tipoCalificacion,
    this.totalesEstudiantes,
  });

  factory CursoParalelo.fromJson(Map<String, dynamic> json) => CursoParalelo(
        idCursoParalelo: json["idCursoParalelo"],
        idCurso: json["idCurso"],
        cursoParalelo: json["cursoParalelo"],
        orden: json["orden"],
        tutor: json["tutor"],
        inspector: json["inspector"],
        idTipoCalificacion: json["idTipoCalificacion"],
        tipoCalificacion: json["tipoCalificacion"],
        totalesEstudiantes:
            json["totalesEstudiantes"] == null ? null : TotalesEstudiantes.fromJson(json["totalesEstudiantes"]),
      );

  Map<String, dynamic> toJson() => {
        "idCursoParalelo": idCursoParalelo,
        "idCurso": idCurso,
        "cursoParalelo": cursoParalelo,
        "orden": orden,
        "tutor": tutor,
        "inspector": inspector,
        "idTipoCalificacion": idTipoCalificacion,
        "tipoCalificacion": tipoCalificacion,
        "totalesEstudiantes": totalesEstudiantes?.toJson(),
      };
}

class TotalesEstudiantes {
  int? matriculados;
  int? hombres;
  int? mujeres;

  TotalesEstudiantes({
    this.matriculados,
    this.hombres,
    this.mujeres,
  });

  factory TotalesEstudiantes.fromJson(Map<String, dynamic> json) => TotalesEstudiantes(
        matriculados: json["matriculados"],
        hombres: json["hombres"],
        mujeres: json["mujeres"],
      );

  Map<String, dynamic> toJson() => {
        "matriculados": matriculados,
        "hombres": hombres,
        "mujeres": mujeres,
      };
}

class ParametrosCalificacion {
  int? idParametroCalificacion;
  String? nombre;
  String? alias;
  double? valor;
  int? orden;
  String? color;
  bool? tareas;

  ParametrosCalificacion({
    this.idParametroCalificacion,
    this.nombre,
    this.alias,
    this.valor,
    this.orden,
    this.color,
    this.tareas,
  });

  factory ParametrosCalificacion.fromJson(Map<String, dynamic> json) => ParametrosCalificacion(
        idParametroCalificacion: json["idParametroCalificacion"],
        nombre: json["nombre"],
        alias: json["alias"],
        valor: json["valor"]?.toDouble(),
        orden: json["orden"],
        color: json["color"],
        tareas: json["tareas"],
      );

  Map<String, dynamic> toJson() => {
        "idParametroCalificacion": idParametroCalificacion,
        "nombre": nombre,
        "alias": alias,
        "valor": valor,
        "orden": orden,
        "color": color,
        "tareas": tareas,
      };
}

class ModoCalificacion {
  int? idModo;
  String? nombre;

  ModoCalificacion({
    this.idModo,
    this.nombre,
  });

  factory ModoCalificacion.fromJson(Map<String, dynamic> json) => ModoCalificacion(
        idModo: json["idModo"],
        nombre: json["nombre"],
      );

  Map<String, dynamic> toJson() => {
        "idModo": idModo,
        "nombre": nombre,
      };
}

class Parcial {
  int? idParcial;
  String? nombre;
  String? alias;
  int? idModalidadDetalle;
  String? modalidadDetalle;
  String? aliasModalidad;
  int? idEstadoParcial;
  String? estadoParcial;
  double? porcentaje;
  bool? evaluacion;
  bool? supletorio;
  DateTime? fechaInicio;
  DateTime? fechaFin;
  int? orden;
  bool? enCurso;
  int? diasLaborables;
  int? idParametroCalificacion;

  Parcial({
    this.idParcial,
    this.nombre,
    this.alias,
    this.idModalidadDetalle,
    this.modalidadDetalle,
    this.aliasModalidad,
    this.idEstadoParcial,
    this.estadoParcial,
    this.porcentaje,
    this.evaluacion,
    this.supletorio,
    this.fechaInicio,
    this.fechaFin,
    this.orden,
    this.enCurso,
    this.diasLaborables,
    this.idParametroCalificacion,
  });

  factory Parcial.fromJson(Map<String, dynamic> json) => Parcial(
        idParcial: json["idParcial"],
        nombre: json["nombre"],
        alias: json["alias"],
        idModalidadDetalle: json["idmodalidad_detalle"],
        modalidadDetalle: json["modalidadDetalle"],
        aliasModalidad: json["aliasModalidad"],
        idEstadoParcial: json["idEstadoParcial"],
        estadoParcial: json["estadoParcial"],
        porcentaje: json["porcentaje"]?.toDouble(),
        evaluacion: json["evaluacion"],
        supletorio: json["supletorio"],
        fechaInicio: json["fechaInicio"] == null ? null : DateTime.parse(json["fechaInicio"]),
        fechaFin: json["fechaFin"] == null ? null : DateTime.parse(json["fechaFin"]),
        orden: json["orden"],
        enCurso: json["enCurso"],
        diasLaborables: json["diasLaborables"],
        idParametroCalificacion: json["idParametroCalificacion"],
      );

  Map<String, dynamic> toJson() => {
        "idParcial": idParcial,
        "nombre": nombre,
        "alias": alias,
        "idmodalidad_detalle": idModalidadDetalle,
        "modalidadDetalle": modalidadDetalle,
        "aliasModalidad": aliasModalidad,
        "idEstadoParcial": idEstadoParcial,
        "estadoParcial": estadoParcial,
        "porcentaje": porcentaje,
        "evaluacion": evaluacion,
        "supletorio": supletorio,
        "fechaInicio": fechaInicio?.toIso8601String(),
        "fechaFin": fechaFin?.toIso8601String(),
        "orden": orden,
        "enCurso": enCurso,
        "diasLaborables": diasLaborables,
        "idParametroCalificacion": idParametroCalificacion,
      };
}
