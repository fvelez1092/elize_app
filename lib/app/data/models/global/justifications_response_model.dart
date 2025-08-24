
import 'dart:convert';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';

// Útil si la API a veces envía enteros como string.
int _parseInt(dynamic value, {required String fieldName}) {
  if (value is int) return value;
  if (value is String) {
    final v = int.tryParse(value);
    if (v != null) return v;
  }
  throw FormatException('Valor inválido para $fieldName: $value');
}

// Parsea archivos que pueden venir como string JSON o lista
List<MyFiles> _parseArchivos(dynamic archivosData) {
  if (archivosData == null) return [];
  
  try {
    // Si viene como string JSON, parsearlo primero
    if (archivosData is String) {
      if (archivosData.isEmpty) return [];
      final List<dynamic> archivosJson = jsonDecode(archivosData);
      return archivosJson.map((x) => MyFiles.fromJson(x)).toList();
    }
    
    // Si viene como lista directa
    if (archivosData is List) {
      return archivosData.map((x) => MyFiles.fromJson(x)).toList();
    }
    
    return [];
  } catch (e) {
    // En caso de error en el parsing, devolver lista vacía
    return [];
  }
}

class JustificationsResponseModel {
  bool ok;
  bool? exit;
  dynamic observacion;
  List<Justification>? datos;
  List<ParcialInfo>? parciales;
  List<ClaseInfo>? clasesInfo;
  bool? verNotas;

  JustificationsResponseModel({
    required this.ok,
    required this.exit,
    required this.observacion,
    required this.datos,
    required this.verNotas,
    required this.parciales,
    required this.clasesInfo,
  });

  factory JustificationsResponseModel.fromJson(Map<String, dynamic> json) {
    return JustificationsResponseModel(
      ok: json["ok"],
      exit: json["exit"],
      observacion: json["observacion"],
      datos: json["datos"] == null
          ? null
          : List<Justification>.from(json["datos"].map((x) => Justification.fromJson(x))),

      parciales: json["parciales"] == null
          ? null
          : List<ParcialInfo>.from(json["parciales"].map((x) => ParcialInfo.fromJson(x))),

      clasesInfo: json["clases"] == null
          ? null
          : List<ClaseInfo>.from(json["clases"].map((x) => ClaseInfo.fromJson(x))),

      verNotas: json["ver_notas"],
    );
  }
}

class Justification {
  final Accion? acciones;
  final List<Clase> clases;
  final Estudiante estudiante;
  final DateTime fechaJustificacion;
  final int id;  // cambiado de bool a int para coincidir con servidor
  final int idCursoParalelo;
  final int idParcial;
  final int num;
  final String parcial;
  final String? urlStorage;  // hacer opcional ya que puede no estar presente
  final bool? estado;  // agregar campo estado del servidor

  Justification({
    this.acciones,
    required this.clases,
    required this.estudiante,
    required this.fechaJustificacion,
    required this.id,
    required this.idCursoParalelo,
    required this.idParcial,
    required this.num,
    required this.parcial,
    this.urlStorage,
    this.estado,
  });

  factory Justification.fromJson(Map<String, dynamic> json) {
    return Justification(
      acciones: json['acciones'] != null ? Accion.fromJson(json['acciones']) : null,
      clases: List<Clase>.from(json['clases'].map((x) => Clase.fromJson(x))),
      estudiante: Estudiante.fromJson(json['estudiante']),
      fechaJustificacion: DateTime.parse(json['fechaJustificacion']),
      id: json['id'] as int, 
      idCursoParalelo: json['idCursoParalelo'],
      idParcial: json['idParcial'],
      num: json['num'],
      parcial: json['parcial'],
      urlStorage: json['urlStorage'], 
      estado: json['estado'],
    );
  }
}

class Accion {
  bool eliminar;
  bool id;
  bool modificar;
  bool visualizar;

  Accion({
    required this.eliminar,
    required this.id,
    required this.modificar,
    required this.visualizar,
  });

  factory Accion.fromJson(Map<String, dynamic> json) => Accion(
        eliminar: json["eliminar"],
        id: json["id"],
        modificar: json["modificar"],
        visualizar: json["visualizar"],
      );

  Map<String, dynamic> toJson() => {
        "eliminar": eliminar,
        "id": id,
        "modificar": modificar,
        "visualizar": visualizar,
      };
}

class Clase {
  final String auditor;
  final String clase;
  final String colorEstadoJustificacion;
  final String creado;
  final String descripcion;
  final bool estado;
  final String estadoJustificacion;
  final List<Hora> horas;
  final int idAuditor;
  final int idEstadoJustificacion;
  final int? idRepresentante;  // puede ser null según el servidor
  final int idRegistroJustificacionIndividual;  // nombre del campo correcto del servidor
  final bool migrable;
  final String? modificado;
  final String? motivoNoMigracion;
  final String nombreClase;
  final String? observaciones;  // puede ser null según servidor
  final int tipoJustificacion;  // cambiado de String a int
  final String tipoUsuario;
  final int? idclases;
  final List<MyFiles>? archivos;

  //"archivos" -> "[{"nombre":"IMG-20250823-WA0007.jpg","path":"assets/justificaciones/10/75/568/IMG-20250823-WA0007.2025-08-23T23:19:10.259Z987.jp…"

  Clase({
    required this.auditor,
    required this.clase,
    required this.colorEstadoJustificacion,
    required this.creado,
    required this.descripcion,
    required this.estado,
    required this.estadoJustificacion,
    required this.horas,
    required this.idAuditor,
    required this.idEstadoJustificacion,
    this.idRepresentante,
    required this.idRegistroJustificacionIndividual,
    required this.migrable,
    this.modificado,
    this.motivoNoMigracion,
    required this.nombreClase,
    this.observaciones,
    required this.tipoJustificacion,
    required this.tipoUsuario,
    this.idclases,
    this.archivos,
  });

  factory Clase.fromJson(Map<String, dynamic> json) => Clase(
        auditor: json["auditor"] ?? '',
        clase: json["clase"] ?? '',
        colorEstadoJustificacion: json["colorEstadoJustificacion"] ?? '',
        creado: json["creado"],  // usar función de parseo personalizada
        descripcion: json["descripcion"] ?? '',
        estado: json["estado"] ?? false,
        estadoJustificacion: json["estadoJustificacion"] ?? '',
        horas: List<Hora>.from(json["horas"]?.map((x) => Hora.fromJson(x)) ?? []),  // parsear lista de horas
        idAuditor: _parseInt(json["idAuditor"], fieldName: 'idAuditor'),
        idEstadoJustificacion: _parseInt(json["idEstadoJustificacion"], fieldName: 'idEstadoJustificacion'),
        idRepresentante: json["idRepresentante"],
        idRegistroJustificacionIndividual: _parseInt(json["idregistrojustificacionindividual"], fieldName: 'idregistrojustificacionindividual'),  // usar nombre correcto del campo
        migrable: json["migrable"] ?? false,
        modificado: json["modificado"],
        motivoNoMigracion: json["motivoNoMigracion"],
        nombreClase: json["nombreClase"] ?? '',
        observaciones: json["observaciones"],
        tipoJustificacion: _parseInt(json["tipoJustificacion"], fieldName: 'tipoJustificacion'),  // parsear como int
        tipoUsuario: json["tipoUsuario"] ?? '',
        idclases: _parseInt(json["idclases"], fieldName: "idclases"),
        archivos: _parseArchivos(json["archivos"]),  // Usar función helper para parsear archivos
      );
}

class Hora {
  final String dia;
  final String estadoJustificacionNombre;
  final String hora;
  final String horaFin;
  final String horaInicio;
  final int idDia;
  final int idEstadoJustificacion;
  final int idHora;
  final String observacion;
  final int ordenDia;
  final int ordenHora;

  const Hora({
    required this.dia,
    required this.estadoJustificacionNombre,
    required this.hora,
    required this.horaFin,
    required this.horaInicio,
    required this.idDia,
    required this.idEstadoJustificacion,
    required this.idHora,
    required this.observacion,
    required this.ordenDia,
    required this.ordenHora,
  });

  factory Hora.fromJson(Map<String, dynamic> json) {
    return Hora(
      dia: json['dia'] as String,
      estadoJustificacionNombre: json['estadoJustificacionNombre'] as String,
      hora: json['hora'] as String,
      horaFin: json['horaFin'] as String,
      horaInicio: json['horaInicio'] as String,
      idDia: _parseInt(json['idDia'], fieldName: 'idDia'),
      idEstadoJustificacion: _parseInt(json['idEstadoJustificacion'], 
        fieldName: 'idEstadoJustificacion'),
      idHora: _parseInt(json['idHora'], fieldName: 'idHora'),
      observacion: json['observacion'] as String,
      ordenDia: _parseInt(json['ordenDia'], fieldName: 'ordenDia'),
      ordenHora: _parseInt(json['ordenHora'], fieldName: 'ordenHora'),
    );
  }

  Map<String, dynamic> toJson() => {
        'dia': dia,
        'estadoJustificacionNombre': estadoJustificacionNombre,
        'hora': hora,
        'horaFin': horaFin,
        'horaInicio': horaInicio,
        'idDia': idDia,
        'idEstadoJustificacion': idEstadoJustificacion,
        'idHora': idHora,
        'observacion': observacion,
        'ordenDia': ordenDia,
        'ordenHora': ordenHora,
      };

  @override
  String toString() {
    return 'Hora{dia: $dia, estadoJustificacionNombre: $estadoJustificacionNombre, hora: $hora, horaFin: $horaFin, horaInicio: $horaInicio, idDia: $idDia, idEstadoJustificacion: $idEstadoJustificacion, idHora: $idHora, observacion: $observacion, ordenDia: $ordenDia, ordenHora: $ordenHora}';
  }
}

class Estudiante {
  final String cursoParalelo;
  final String estudiante;
  final dynamic foto;  // cambiar de String a dynamic para manejar objeto complejo
  final dynamic idMatricula;  // puede ser int o String según el servidor

  Estudiante({
    required this.cursoParalelo,
    required this.estudiante,
    required this.foto,
    required this.idMatricula,
  });

  factory Estudiante.fromJson(Map<String, dynamic> json) {
    return Estudiante(
      cursoParalelo: json['cursoParalelo'] as String,
      estudiante: json['estudiante'] as String,
      foto: json['foto'],  // puede ser objeto complejo o string
      idMatricula: json['idMatricula'],  // puede ser int o string
    );
  }

  Map<String, dynamic> toJson() => {
        'cursoParalelo': cursoParalelo,
        'estudiante': estudiante,
        'foto': foto,
        'idMatricula': idMatricula,
      };

  @override
  String toString() {
    return 'Estudiante{cursoParalelo: $cursoParalelo, estudiante: $estudiante, foto: $foto, idMatricula: $idMatricula}';
  }
}

class ClaseInfo {
  final int id;
  final int idCursoParalelo;
  final String asignatura;
  final List<HorarioInfo> horarios;

  ClaseInfo({
    required this.id,
    required this.idCursoParalelo,
    required this.asignatura,
    required this.horarios,
  });

  factory ClaseInfo.fromJson(Map<String, dynamic> json) {
    return ClaseInfo(
      id: json['id'] as int,
      asignatura: json['asignatura'] as String,
      idCursoParalelo: json['idCursoParalelo'] as int,
      horarios: (json['horarios'] as List<dynamic>)
          .map((e) => HorarioInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

}

class HorarioInfo {
  final int id;
  final int idClase;
  final int idDia;
  final int idHora;
  final int numeroDia;
  final String dia;
  final int ordenDia;
  final String hora;
  final int ordenHora;
  final String horaInicio;
  final String horaFin;

  HorarioInfo({
    required this.id,
    required this.idClase,
    required this.idDia,
    required this.idHora,
    required this.numeroDia,
    required this.dia,
    required this.ordenDia,
    required this.hora,
    required this.ordenHora,
    required this.horaInicio,
    required this.horaFin,
  });

  factory HorarioInfo.fromJson(Map<String, dynamic> json) {
    return HorarioInfo(
      id: json['id'] as int,
      idClase: json['idClase'] as int,
      idDia: json['idDia'] as int,
      idHora: json['idHora'] as int,
      numeroDia: json['numeroDia'] as int,
      dia: json['dia'] as String,
      ordenDia: json['ordenDia'] as int,
      hora: json['hora'] as String,
      ordenHora: json['ordenHora'] as int,
      horaInicio: json['horaInicio'] as String,
      horaFin: json['horaFin'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'idClase': idClase,
      'idDia': idDia,
      'idHora': idHora,
      'numeroDia': numeroDia,
      'dia': dia,
      'ordenDia': ordenDia,
      'hora': hora,
      'ordenHora': ordenHora,
      'horaInicio': horaInicio,
      'horaFin': horaFin,
    };
  }

  @override
  String toString() {
    return 'HorarioInfo{id: $id, idClase: $idClase, idDia: $idDia, idHora: $idHora, numeroDia: $numeroDia}';
  }
}

class ParcialesResponseModel {
    final bool ok;
    final bool? exit;
    final List<ParcialInfo> datos;
    final bool verNotas;
    final dynamic observacion;

    ParcialesResponseModel({
      required this.ok,
      this.exit,
      required this.datos,
      required this.verNotas,
      this.observacion,
    });

    factory ParcialesResponseModel.fromJson(Map<String, dynamic> json) {
      return ParcialesResponseModel(
        ok: json['ok'] as bool,
        exit: json['exit'] as bool?,
        datos: (json['datos'] as List<dynamic>)
            .map((e) => ParcialInfo.fromJson(e as Map<String, dynamic>))
            .toList(),
        verNotas: json['ver_notas'] as bool,
        observacion: json['observacion'],
    );
  }
}

class ParcialInfo {
  final int id;
  final int idModalidadDetalle;
  final int? idParametroCalificacion;
  final String modalidadDetalle;
  final String nombre;
  final String alias;
  final String aliasModalidadDetalle;
  final String estadoParcial;
  final String porcentaje;
  final bool evaluacion;
  final bool supletorio;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final int orden;
  final bool enCurso;
  final int diasLaborables;

  ParcialInfo({
    required this.id,
    required this.idModalidadDetalle,
    this.idParametroCalificacion,
    required this.modalidadDetalle,
    required this.nombre,
    required this.alias,
    required this.aliasModalidadDetalle,
    required this.estadoParcial,
    required this.porcentaje,
    required this.evaluacion,
    required this.supletorio,
    required this.fechaInicio,
    required this.fechaFin,
    required this.orden,
    required this.enCurso,
    required this.diasLaborables,
  });

  factory ParcialInfo.fromJson(Map<String, dynamic> json) {
    return ParcialInfo(
      id: json['id'] as int,
      idModalidadDetalle: json['idModalidadDetalle'] as int,
      idParametroCalificacion: json['idParametroCalificacion'] as int?,
      modalidadDetalle: json['modalidadDetalle'] as String,
      nombre: json['nombre'] as String,
      alias: json['alias'] as String,
      aliasModalidadDetalle: json['aliasModalidadDetalle'] as String,
      estadoParcial: json['estadoParcial'] as String,
      porcentaje: json['porcentaje'] as String,
      evaluacion: json['evaluacion'] as bool,
      supletorio: json['supletorio'] as bool,
      fechaInicio: DateTime.parse(json['fechaInicio'] as String),
      fechaFin: DateTime.parse(json['fechaFin'] as String),
      orden: json['orden'] as int,
      enCurso: json['enCurso'] as bool,
      diasLaborables: json['diasLaborables'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'idModalidadDetalle': idModalidadDetalle,
      'idParametroCalificacion': idParametroCalificacion,
      'modalidadDetalle': modalidadDetalle,
      'nombre': nombre,
      'alias': alias,
      'aliasModalidadDetalle': aliasModalidadDetalle,
      'estadoParcial': estadoParcial,
      'porcentaje': porcentaje,
      'evaluacion': evaluacion,
      'supletorio': supletorio,
      'fechaInicio': fechaInicio.toIso8601String(),
      'fechaFin': fechaFin.toIso8601String(),
      'orden': orden,
      'enCurso': enCurso,
      'diasLaborables': diasLaborables,
    };
  }

  @override
  String toString() {
    return 'ParcialInfo{id: $id, idModalidadDetalle: $idModalidadDetalle, idParametroCalificacion: $idParametroCalificacion, modalidadDetalle: $modalidadDetalle, nombre: $nombre, alias: $alias, aliasModalidadDetalle: $aliasModalidadDetalle, estadoParcial: $estadoParcial, porcentaje: $porcentaje, evaluacion: $evaluacion, supletorio: $supletorio, fechaInicio: $fechaInicio, fechaFin: $fechaFin, orden: $orden, enCurso: $enCurso, diasLaborables: $diasLaborables}';
  }
}

