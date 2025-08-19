class Justification {
  final Accion acciones;
  final List<Clase> clases;
  final Estudiante estudiante;
  final DateTime fechaJustificacion;
  final bool id;
  final String idCursoParalelo;

  Justification({
    required this.acciones,
    required this.clases,
    required this.estudiante,
    required this.fechaJustificacion,
    required this.id,
    required this.idCursoParalelo,
  });

  factory Justification.fromJson(Map<String, dynamic> json) {
    return Justification(
      acciones: Accion.fromJson(json['acciones']),
      clases: List<Clase>.from(json['clases'].map((x) => Clase.fromJson(x))),
      estudiante: Estudiante.fromJson(json['estudiante']),
      fechaJustificacion: DateTime.parse(json['fechaJustificacion']),
      id: json['id'],
      idCursoParalelo: json['idCursoParalelo'],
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
  final DateTime creado;
  final String descripcion;
  final bool estado;
  final String estadoJustificacion;
  final Hora horas;
  final String idAuditor;
  final String idEstadoJustificacion;
  final bool idRepresentante;
  final String idRegistroJustificacionIndividual;
  final bool migrable;
  final String? modificado;
  final String? motivoNoMigracion;
  final String nombreClase;
  final String observaciones;
  final String tipoJustificacion;
  final String tipoUsuario;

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
    required this.idRepresentante,
    required this.idRegistroJustificacionIndividual,
    required this.migrable,
    required this.modificado,
    required this.motivoNoMigracion,
    required this.nombreClase,
    required this.observaciones,
    required this.tipoJustificacion,
    required this.tipoUsuario,
  });

  factory Clase.fromJson(Map<String, dynamic> json) => Clase(
        auditor: json["auditor"],
        clase: json["clase"],
        colorEstadoJustificacion: json["colorEstadoJustificacion"],
        creado: DateTime.parse(json["creado"]),
        descripcion: json["descripcion"],
        estado: json["estado"],
        estadoJustificacion: json["estadoJustificacion"],
        horas: Hora.fromJson(json["horas"]),
        idAuditor: json["idAuditor"],
        idEstadoJustificacion: json["idEstadoJustificacion"],
        idRepresentante: json["idRepresentante"],
        idRegistroJustificacionIndividual:
            json["idRegistroJustificacionIndividual"],
        migrable: json["migrable"],
        modificado: json["modificado"] ?? '',
        motivoNoMigracion: json["motivoNoMigracion"] ?? '',
        nombreClase: json["nombreClase"],
        observaciones: json["observaciones"] ?? '',
        tipoJustificacion: json["tipoJustificacion"],
        tipoUsuario: json["tipo_usuario"],
      );
}

class Hora {
  final String dia;
  final String estadoJustificacionNombre;
  final String hora;
  final String horaFin;
  final String horaInicio;
  final String idDia;
  final String idEstadoJustificacion;
  final String idHora;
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
      idDia: json['idDia'] as String,
      idEstadoJustificacion: json['idEstadoJustificacion'] as String,
      idHora: json['idHora'] as String,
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

  // Útil si la API a veces envía enteros como string.
  static int _parseInt(dynamic value, {required String fieldName}) {
    if (value is int) return value;
    if (value is String) {
      final v = int.tryParse(value);
      if (v != null) return v;
    }
    throw FormatException('Valor inválido para $fieldName: $value');
  }
}

class Estudiante {
  final String cursoParalelo;
  final String estudiante;
  final String fogo;
  final String idMatricula;

  Estudiante({
    required this.cursoParalelo,
    required this.estudiante,
    required this.fogo,
    required this.idMatricula,
  });

  factory Estudiante.fromJson(Map<String, dynamic> json) {
    return Estudiante(
      cursoParalelo: json['cursoParalelo'] as String,
      estudiante: json['estudiante'] as String,
      fogo: json['fogo'] as String,
      idMatricula: json['idMatricula'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'cursoParalelo': cursoParalelo,
        'estudiante': estudiante,
        'fogo': fogo,
        'idMatricula': idMatricula,
      };

  @override
  String toString() {
    return 'Estudiante{cursoParalelo: $cursoParalelo, estudiante: $estudiante, fogo: $fogo, idMatricula: $idMatricula}';
  }
}
