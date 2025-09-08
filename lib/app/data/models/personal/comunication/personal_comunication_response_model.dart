import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';

class PersonalComunicationResponseModel {
  bool? ok;
  dynamic observacion;
  List<PersonalComunication>? datos;
  bool? verNotas;
  bool? exit;

  PersonalComunicationResponseModel({
    this.ok,
    this.observacion,
    this.datos,
    this.verNotas,
    this.exit,
  });

  factory PersonalComunicationResponseModel.fromJson(
      Map<String, dynamic> json) {
    return PersonalComunicationResponseModel(
      ok: json["ok"],
      observacion: json["observacion"],
      datos: json["datos"] == null
          ? []
          : List<PersonalComunication>.from(
              json["datos"]!.map((x) => PersonalComunication.fromJson(x))),
      verNotas: json["ver_notas"],
      exit: json["exit"],
    );
  }
}

class PersonalComunication {
  int? idEncabezado;
  int? idforma;
  int? idPersonaValidacion;
  int? idcategoria;
  int? idprioridad;
  int? idemisor;
  int? vieneDePersonal;
  int? totalReceptores;
  int? totalVistos;
  int? totalNoVistos;
  int? totalMovil;
  int? totalWeb;

  String? tipoComunicacion;
  String? asunto;
  String? detalle;
  String? nombreChatPartner;
  String? nombreReceptor;
  String? receptor;
  String? categoria;
  String? prioridad;
  String? emisor;

  bool? tieneArchivos;
  bool? borrador;
  bool? programado;
  bool? papelera;
  bool? favorito;
  bool? importante;
  bool? visto;
  bool? respuesta;
  bool? isPersonal;
  bool? enviarRespuesta;
  bool? estadoEncabezado;

  List<MyFiles>? archivos;

  DateTime? fechaCreacion;
  DateTime? fechaActualizacionEncabezado;
  DateTime? fechaProgramacion;
  DateTime? fechaCaducidad;
  
  List<ComunicacionesDetalle>? comunicacionesDetalle;
  List<Respuesta>? respuestas;

  Forma? forma;
  
  PersonalComunication(
      {this.idEncabezado,
      this.idcategoria,
      this.tipoComunicacion,
      this.idforma,
      this.idprioridad,
      this.idemisor,
      this.asunto,
      this.detalle,
      this.tieneArchivos,
      this.archivos,
      this.borrador,
      this.programado,
      this.papelera,
      this.favorito,
      this.importante,
      this.fechaCreacion,
      this.fechaActualizacionEncabezado,
      this.estadoEncabezado,
      this.comunicacionesDetalle,
      this.nombreReceptor, // Puede ser "Grupal (#)"
      this.receptor,
      this.totalReceptores,
      this.totalVistos,
      this.totalNoVistos,
      this.totalMovil,
      this.totalWeb,
      this.categoria,
      this.prioridad,
      this.emisor,
      this.nombreChatPartner,
      this.fechaProgramacion,
      this.isPersonal,
      this.respuesta,
      this.respuestas,
      this.enviarRespuesta,
      this.vieneDePersonal,
      this.fechaCaducidad,
      this.visto});

  PersonalComunication copyWith({
    PersonalComunication? communication,
  }) {
    return PersonalComunication(
      idcategoria: communication?.idcategoria ?? idcategoria,
      idEncabezado: communication?.idEncabezado ?? idEncabezado,
      tipoComunicacion: communication?.tipoComunicacion ?? tipoComunicacion,
      idforma: communication?.idforma ?? idforma,
      idprioridad: communication?.idprioridad ?? idprioridad,
      idemisor: communication?.idemisor ?? idemisor,
      emisor: communication?.emisor ?? emisor,
      asunto: communication?.asunto ?? asunto,
      detalle: communication?.detalle ?? detalle,
      archivos: communication?.archivos ?? archivos,
      tieneArchivos: communication?.tieneArchivos ?? tieneArchivos,
      borrador: communication?.borrador ?? borrador,
      programado: communication?.programado ?? programado,
      papelera: communication?.papelera ?? papelera,
      favorito: communication?.favorito ?? favorito,
      importante: communication?.importante ?? importante,
      fechaCreacion: communication?.fechaCreacion ?? fechaCreacion,
      nombreChatPartner: communication?.nombreChatPartner ?? nombreChatPartner,
      fechaActualizacionEncabezado:
          communication?.fechaActualizacionEncabezado ??
              fechaActualizacionEncabezado,
      estadoEncabezado: communication?.estadoEncabezado ?? estadoEncabezado,
      comunicacionesDetalle:
          communication?.comunicacionesDetalle ?? comunicacionesDetalle,
      nombreReceptor: communication?.nombreReceptor ?? nombreReceptor,
      receptor: communication?.receptor ?? receptor,
      totalReceptores: communication?.totalReceptores ?? totalReceptores,
      totalVistos: communication?.totalVistos ?? totalVistos,
      totalNoVistos: communication?.totalNoVistos ?? totalNoVistos,
      totalMovil: communication?.totalMovil ?? totalMovil,
      totalWeb: communication?.totalWeb ?? totalWeb,
      categoria: communication?.categoria ?? categoria,
      prioridad: communication?.prioridad ?? prioridad,
      fechaProgramacion: communication?.fechaProgramacion ?? fechaProgramacion,
      respuesta: communication?.respuesta ?? respuesta,
      respuestas: communication?.respuestas ?? respuestas,
      enviarRespuesta: communication?.enviarRespuesta ?? enviarRespuesta,
      fechaCaducidad: communication?.fechaCaducidad ?? fechaCaducidad,
      vieneDePersonal: communication?.vieneDePersonal ?? vieneDePersonal,
      visto: communication?.visto ?? visto,
    );
  }

  static int getNumberFromString(dynamic value) {
    if (value is String) {
      return int.parse(value);
    } else if (value is int) {
      return value;
    } else {
      return 0;
    }
  }

  static String getStringFromDynamic(dynamic value) {
    if (value is String) {
      return value;
    } else if (value is int) {
      return value.toString();
    } else {
      return "";
    }
  }

  static bool getBooleanFromString(dynamic value) {
    if (value is String) {
      return value == "1";
    } else if (value is int && value == 1 || value == 0) {
      return value == 1;
    } else {
      return false;
    }
  }

  factory PersonalComunication.fromJson(Map<String, dynamic> json) {
    return PersonalComunication(
      idEncabezado: json["idEncabezado"],
      idcategoria: json["idCategoria"],
      tipoComunicacion: json["tipoComunicacion"],
      idforma: json["idForma"],
      idprioridad: json["idPrioridad"] ?? json["idprioridad"],
      // idcuandoComunicar: json["idcuando_comunicar"],
      idemisor: json["idemisor"],
      // idrol: json["idrol"],
      asunto: json["asunto"],
      archivos: json["archivosDetalle"] == null
          ? null
          : List<MyFiles>.from(
              json["archivosDetalle"].map((x) => MyFiles.fromJson(x))),
      detalle: PersonalComunication.getStringFromDynamic(json["detalle"]),
      tieneArchivos: json["archivos"],
      borrador: json["borrador"],
      programado: json["programado"],
      papelera: json["papelera"],
      favorito: json["favorito"],
      importante: json["importante"],
      fechaCreacion: json["fechaCreacionEncabezado"] == null
          ? null
          : DateTime.tryParse(json["fechaCreacionEncabezado"]),
      fechaActualizacionEncabezado:
          json["fecha_actualizacion_encabezado"] == null
              ? null
              : DateTime.tryParse(json["fecha_actualizacion_encabezado"]),
      estadoEncabezado: json["estado_encabezado"],
      comunicacionesDetalle: json["comunicaciones_detalle"] == null
          ? []
          : List<ComunicacionesDetalle>.from(json["comunicaciones_detalle"]!
              .map((x) => ComunicacionesDetalle.fromJson(x))),
      nombreReceptor:json["nombreReceptor"],
      receptor: PersonalComunication.getStringFromDynamic(json["receptor"]),
      totalReceptores: json["totalReceptores"],
      totalVistos: json["totalVistos"],
      totalNoVistos: json["totalNoVistos"],
      totalMovil: json["totalMovil"],
      totalWeb: json["totalWeb"],
      categoria: PersonalComunication.getStringFromDynamic(json["categoria"]),
      // idclasificacion: json["idclasificacion"],
      // clasificacion: json["clasificacion"],
      // forma: formaValues.map[json["forma"]]!,
      prioridad: PersonalComunication.getStringFromDynamic(json["prioridad"]),
      emisor: json["emisor"],
      nombreChatPartner:
          PersonalComunication.getStringFromDynamic(json["nombreChatPartner"]),
      // rol: json["rol"],
      // cuandoComunicar: cuandoComunicarValues.map[json["cuando_comunicar"]]!,,
      fechaProgramacion: json["fechaProgramacion"] != null
          ? DateTime.tryParse(json["fechaProgramacion"])
          : null,
      isPersonal: json["isPersonal"],
      respuesta: json["respuesta"],
      respuestas: json["respuestas"] != null
          ? List<Respuesta>.from(
              json["respuestas"].map((x) => Respuesta.fromJson(x)))
          : [],
      enviarRespuesta: json["enviarRespuesta"],
      fechaCaducidad: json["fechaCaducidad"] != null
          ? DateTime.tryParse(json["fechaCaducidad"])
          : null,
      vieneDePersonal:
          PersonalComunication.getNumberFromString(json["vieneDePersonal"]),
      visto: json["visto"],
    );
  }
}

class ComunicacionesDetalle {
  String? receptor;
  FotoMatricula? fotoMatricula;
  int? idreceptor2; // Campo requerido por el backend para iniciar chats
  String? receptor2;
  String? cursoParalelo;
  bool? visto;
  DateTime? fechaVisto;
  String? vistoPlataforma;

  ComunicacionesDetalle({
    this.receptor,
    this.fotoMatricula,
    this.idreceptor2, // Campo requerido por backend
    this.receptor2,
    this.cursoParalelo,
    this.visto,
    this.fechaVisto,
    this.vistoPlataforma,
  });

  factory ComunicacionesDetalle.fromJson(Map<String, dynamic> json) =>
      ComunicacionesDetalle(
        receptor: PersonalComunication.getStringFromDynamic(json["receptor"]),
        fotoMatricula: json["fotoMatricula"] == null
            ? null
            : FotoMatricula.fromJson(json["fotoMatricula"]),
        idreceptor2: json["idreceptor2"], // Campo requerido por backend
        receptor2: PersonalComunication.getStringFromDynamic(json["receptor2"]),
        cursoParalelo:
            PersonalComunication.getStringFromDynamic(json["cursoParalelo"]),
        visto: json["visto"],
        fechaVisto: json["fechaVisto"] == null
            ? null
            : DateTime.tryParse(json["fechaVisto"]),
        vistoPlataforma:
            PersonalComunication.getStringFromDynamic(json["vistoPlataforma"]),
      );
}

class FotoMatricula {
  String? nombre;
  String? nuevoNombre;
  String? thumbnail;
  String? path;

  FotoMatricula({
    this.nombre,
    this.nuevoNombre,
    this.thumbnail,
    this.path,
  });

  factory FotoMatricula.fromJson(Map<String, dynamic> json) => FotoMatricula(
        nombre: PersonalComunication.getStringFromDynamic(json["nombre"]),
        nuevoNombre:
            PersonalComunication.getStringFromDynamic(json["nuevo_nombre"]),
        thumbnail: PersonalComunication.getStringFromDynamic(json["thumbnail"]),
        path: PersonalComunication.getStringFromDynamic(json["path"]),
      );

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nuevo_nombre": nuevoNombre,
        "thumbnail": thumbnail,
        "path": path,
      };
}

enum Forma { grupal, individual }

final formaValues = {"GRUPAL": Forma.grupal, "INDIVIDUAL": Forma.individual};
