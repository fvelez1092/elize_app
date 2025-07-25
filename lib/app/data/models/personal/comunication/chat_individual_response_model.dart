import 'package:elize/app/data/models/representative/activitie_response_model.dart';

class ChatIndividualResponse {
  final bool? ok;
  final String? observacion;
  final List<ChatIndividual>? datos; 
  final bool? verNotas;

  ChatIndividualResponse({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
  });

  factory ChatIndividualResponse.fromJson(Map<String, dynamic> json) {
    return ChatIndividualResponse(
      ok: json['ok'] as bool?,
      observacion: json['observacion'] as String?,
      datos: (json['datos'] as List<dynamic>?) // ✅ CORREGIDO: usar "datos"
          ?.map((e) => ChatIndividual.fromJson(e as Map<String, dynamic>))
          .toList(),
      verNotas: json['ver_notas'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
        'ok': ok,
        'observacion': observacion,
        'datos': datos?.map((e) => e.toJson()).toList(),
        'ver_notas': verNotas,
      };
}

class ChatIndividual {
  final int id;
  final int idPersonaEstudiante;
  final int idPersonaRepresentante;
  final String nombres;
  final String nombresDocente;
  final MyFiles foto; // ✅ CORREGIDO: foto es un objeto, no string
  final String curso;
  final String comentario;
  final DateTime fechaCreacion;
  final bool respuestaDocente;
  final List<SubRespuesta> subRespuestas;

  ChatIndividual({
    required this.id,
    required this.idPersonaEstudiante,
    required this.idPersonaRepresentante,
    required this.nombres,
    required this.nombresDocente,
    required this.foto,
    required this.curso,
    required this.comentario,
    required this.fechaCreacion,
    this.respuestaDocente = false,
    List<SubRespuesta>? subRespuestas,
  }) : subRespuestas = subRespuestas ?? [];

  factory ChatIndividual.fromJson(Map<String, dynamic> json) {
    return ChatIndividual(
      id: json['id'] as int? ?? 0,
      idPersonaEstudiante: json['idPersonaEstudiante'] as int? ?? 0,
      idPersonaRepresentante: json['idPersonaRepresentante'] as int? ?? 0,
      nombres: json['nombres'] as String? ?? '',
      nombresDocente: json['nombresDocente'] as String? ?? '',
      foto: json['foto'] != null ? MyFiles.fromJson(json['foto']): MyFiles(nombre: "", nuevoNombre: "", path: "", size: 0),
      curso: json['curso'] as String? ?? '',
      comentario: json['comentario'] as String? ?? '',
      fechaCreacion: json['fechaCreacion'] != null 
          ? DateTime.parse(json['fechaCreacion'] as String)
          : DateTime.now(),
      respuestaDocente: json['respuestaDocente'] as bool? ?? false,
      subRespuestas: (json['subRespuestas'] as List<dynamic>?)
              ?.map((e) => SubRespuesta.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'idPersonaEstudiante': idPersonaEstudiante,
        'idPersonaRepresentante': idPersonaRepresentante,
        'nombres': nombres,
        'nombresDocente': nombresDocente,
        'foto': foto,
        'curso': curso,
        'comentario': comentario,
        'fechaCreacion': fechaCreacion.toIso8601String(),
        'respuestaDocente': respuestaDocente,
        'subRespuestas': subRespuestas.map((e) => e.toJson()).toList(),
      };
}

class SubRespuesta {
  final int id;
  final String nombres;
  final String? foto;
  final String curso;
  final String comentario;
  final DateTime fechaCreacion;
  final bool respuestaDocente;
  

  SubRespuesta({
    required this.id,
    required this.nombres,
    this.foto,
    required this.curso,
    required this.comentario,
    required this.fechaCreacion,
    this.respuestaDocente = true,
  });

  factory SubRespuesta.fromJson(Map<String, dynamic> json) {
    return SubRespuesta(
      id: json['id'] as int? ?? 0,
      nombres: json['nombres'] as String? ?? '',
      foto: json['foto'] as String?,
      curso: json['curso'] as String? ?? '',
      comentario: json['comentario'] as String? ?? '',
      fechaCreacion: json['fechaCreacion'] != null 
          ? DateTime.parse(json['fechaCreacion'] as String)
          : DateTime.now(),
      respuestaDocente: json['respuestaDocente'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombres': nombres,
        'foto': foto,
        'curso': curso,
        'comentario': comentario,
        'fechaCreacion': fechaCreacion.toIso8601String(),
        'respuestaDocente': respuestaDocente,
      };
}
