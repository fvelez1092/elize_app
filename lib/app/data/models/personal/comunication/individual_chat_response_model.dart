import 'dart:convert';

import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';

/// Modelo específico para la respuesta de chats individuales
/// Coincide exactamente con la estructura que devuelve el endpoint /chats-individuales
IndividualChatResponseModel individualChatResponseModelFromJson(String str) =>
    IndividualChatResponseModel.fromJson(json.decode(str));

String individualChatResponseModelToJson(IndividualChatResponseModel data) =>
    json.encode(data.toJson());

class IndividualChatResponseModel {
  bool? ok;
  String? observacion;
  String? mensajeAdicional;
  List<IndividualChatItem>? datos;

  IndividualChatResponseModel({
    this.ok,
    this.observacion,
    this.mensajeAdicional,
    this.datos,
  });

  factory IndividualChatResponseModel.fromJson(Map<String, dynamic> json) =>
      IndividualChatResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        mensajeAdicional: json["mensajeAdicional"],
        datos: json["datos"] == null
            ? []
            : List<IndividualChatItem>.from(
                json["datos"]!.map((x) => IndividualChatItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "mensajeAdicional": mensajeAdicional,
        "datos": datos == null
            ? []
            : List<dynamic>.from(datos!.map((x) => x.toJson())),
      };
}

class IndividualChatItem {
  int? idComunicacion;
  int? idEmisor;
  int? idEstudiante;
  EstudianteChat? estudiante;
  RepresentanteChat? representante;
  UltimoMensajeChat? ultimoMensaje;
  EstadisticasChat? estadisticas;

  IndividualChatItem({
    this.idComunicacion,
    this.idEmisor,
    this.estudiante,
    this.representante,
    this.ultimoMensaje,
    this.estadisticas,
  });

  PersonalComunication toPersonalComunication(
      String asuntoDelComunicado, String detalleDelComunicado) {
    return PersonalComunication(
      idEncabezado: idComunicacion,
      idemisor: idEmisor,
      // Asignar asunto y detalle si tienes esos datos en el modelo
      asunto: asuntoDelComunicado, // Ejemplo: puedes ajustar según tu lógica
      detalle: detalleDelComunicado,
      comunicacionesDetalle: [
        if (estudiante != null)
          ComunicacionesDetalle(
            receptor: estudiante?.nombres,
            fotoMatricula: estudiante?.foto != null
                ? FotoMatricula(
                    nombre: estudiante?.foto?.nombre,
                    nuevoNombre: estudiante?.foto?.nuevoNombre,
                    thumbnail: estudiante?.foto?.thumbnail,
                    path: estudiante?.foto?.path,
                  )
                : null,
            cursoParalelo: estudiante?.curso,
          ),
      ],
      // Puedes agregar más campos si tienes la información
    );
  }

  factory IndividualChatItem.fromJson(Map<String, dynamic> json) =>
      IndividualChatItem(
        idComunicacion: json["idComunicacion"],
        idEmisor: json["idEmisor"],
        estudiante: json["estudiante"] == null
            ? null
            : EstudianteChat.fromJson(json["estudiante"]),
        representante: json["representante"] == null
            ? null
            : RepresentanteChat.fromJson(json["representante"]),
        ultimoMensaje: json["ultimoMensaje"] == null
            ? null
            : UltimoMensajeChat.fromJson(json["ultimoMensaje"]),
        estadisticas: json["estadisticas"] == null
            ? null
            : EstadisticasChat.fromJson(json["estadisticas"]),
      );

  Map<String, dynamic> toJson() => {
        "idComunicacion": idComunicacion,
        "idEmisor": idEmisor,
        "estudiante": estudiante?.toJson(),
        "representante": representante?.toJson(),
        "ultimoMensaje": ultimoMensaje?.toJson(),
        "estadisticas": estadisticas?.toJson(),
      };
}

class EstudianteChat {
  int? idPersonaEstudiante;
  String? nombres;
  String? curso;
  FotoEstudiante? foto;

  EstudianteChat({
    this.idPersonaEstudiante,
    this.nombres,
    this.curso,
    this.foto,
  });

  factory EstudianteChat.fromJson(Map<String, dynamic> json) => EstudianteChat(
        idPersonaEstudiante: json["idPersonaEstudiante"],
        nombres: json["nombres"],
        curso: json["curso"],
        foto:
            json["foto"] == null ? null : FotoEstudiante.fromJson(json["foto"]),
      );

  Map<String, dynamic> toJson() => {
        "idPersonaEstudiante": idPersonaEstudiante,
        "nombres": nombres,
        "curso": curso,
        "foto": foto?.toJson(),
      };
}

class FotoEstudiante {
  String? nombre;
  String? nuevoNombre;
  String? thumbnail;
  String? path;

  FotoEstudiante({
    this.nombre,
    this.nuevoNombre,
    this.thumbnail,
    this.path,
  });

  factory FotoEstudiante.fromJson(Map<String, dynamic> json) => FotoEstudiante(
        nombre: json["nombre"],
        nuevoNombre: json["nuevo_nombre"],
        thumbnail: json["thumbnail"],
        path: json["path"],
      );

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "thumbnail": thumbnail,
        "path": path,
      };
}

class RepresentanteChat {
  int? idPersonaRepresentante;
  String? nombres;

  RepresentanteChat({
    this.idPersonaRepresentante,
    this.nombres,
  });

  factory RepresentanteChat.fromJson(Map<String, dynamic> json) =>
      RepresentanteChat(
        idPersonaRepresentante: json["idPersonaRepresentante"],
        nombres: json["nombres"],
      );

  Map<String, dynamic> toJson() => {
        "idPersonaRepresentante": idPersonaRepresentante,
        "nombres": nombres,
      };
}

class UltimoMensajeChat {
  String? id;
  String? comentario;
  DateTime? fechaCreacion;

  UltimoMensajeChat({
    this.id,
    this.comentario,
    this.fechaCreacion,
  });

  factory UltimoMensajeChat.fromJson(Map<String, dynamic> json) =>
      UltimoMensajeChat(
        id: json["id"],
        comentario: json["comentario"],
        fechaCreacion: json["fechaCreacionEncabezado"] != null
            ? DateTime.tryParse(json["fechaCreacionEncabezado"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "comentario": comentario,
        "fechaCreacion": fechaCreacion,
      };
}

class EstadisticasChat {
  int? totalMensajes;

  EstadisticasChat({
    this.totalMensajes,
  });

  factory EstadisticasChat.fromJson(Map<String, dynamic> json) =>
      EstadisticasChat(
        totalMensajes: json["totalMensajes"],
      );

  Map<String, dynamic> toJson() => {
        "totalMensajes": totalMensajes,
      };
}
