// To parse this JSON data, do
//
//     final filterComunicationResponseModel = filterComunicationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/personal/comunication/individual_chat_response_model.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:logger/logger.dart';

final _logger = Logger();

PersonalComunicationResponseModel filterComunicationResponseModelFromJson(
        String str) =>
    PersonalComunicationResponseModel.fromJson(json.decode(str));

// String filterComunicationResponseModelToJson(PersonalComunicationResponseModel data) => json.encode(data.toJson());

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
    try {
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
    } catch (e, stackTrace) {
      // Imprimir error de parsing para debugging
      _logger.e('''❌ Error al parsear PersonalComunicationResponseModel: $e
      📍 StackTrace: $stackTrace
      📄 JSON recibido: $json''');

      // Devolver un modelo con datos vacíos pero estructuralmente válido
      return PersonalComunicationResponseModel(
        ok: false,
        observacion: 'Error al procesar respuesta del servidor',
        datos: [],
        verNotas: false,
        exit: null,
      );
    }
  }

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "observacion": observacion,
  //       "datos": datos == null ? [] : List<dynamic>.from(datos!.map((x) => x.toJson())),
  //       "ver_notas": verNotas,
  //     };
}

class PersonalComunication {
  int? idPersonaValidacion;
  int? idEncabezado;
  // int? idperiodo;
  int? idcategoria;
  // int? idtipoComunicacion;
  String? tipoComunicacion;
  int? idforma;
  int? idprioridad;
  // int? idcuandoComunicar;
  int? idemisor;
  // int? idrol;
  String? asunto;
  String? detalle;
  // bool? favoritoEncabezado;
  // bool? importanteEncabezado;
  // DateTime? fechaComunicacion;
  // String? fechaComunicado;
  // List<MyFiles>? archivos;
  bool? archivos;
  List<MyFiles>? archivosDetalle;
  // bool? filtros;
  // String? filtrosEmail;
  bool? borrador;
  bool? programado;
  bool? papelera;
  bool? favorito;
  bool? importante;
  int? vieneDePersonal;
  DateTime? fechaCreacion;
  DateTime? fechaActualizacionEncabezado;
  // String? creadoEncabezado;
  // String? modificadoEncabezado;
  bool? estadoEncabezado;
  List<ComunicacionesDetalle>? comunicacionesDetalle;
  String? nombreReceptor;
  String? receptor;
  int? totalReceptores;
  int? totalVistos;
  int? totalNoVistos;
  int? totalMovil;
  int? totalWeb;
  String? categoria;
  // int? idclasificacion;
  // String? clasificacion;
  Forma? forma;
  String? prioridad;
  String? emisor;
  // String? rol;
  // CuandoComunicar? cuandoComunicar;
  bool? isPersonal;

  DateTime? fechaProgramacion;

  bool? respuesta;
// por la notificacion para encolar
  List<Respuesta>? respuestas;

  bool? enviarRespuesta;
  DateTime? fechaCaducidad;

  // ═══════════════════════════════════════════════════════════════════════════════
  // GETTERS Y MÉTODOS ÚTILES PARA PERSONAL/DOCENTES
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Determina si esta comunicación fue enviada por el docente/personal actual
  ///
  ///
  /// Lógica (en orden de prioridad):
  /// 1. Usar campo 'categoria' del backend (ya corregido)
  /// 2. Fallback: Comparar idemisor con ID del docente actual
  /// 3. Último fallback: Usar isPersonal
  bool get isEnviado {
    // Prioridad 1: Usar el campo 'categoria' del backend (ya corregido)
    if (categoria != null && categoria!.isNotEmpty) {
      return categoria!.toLowerCase().contains('enviado');
    }

    // Fallback 1: Comparar idemisor con el ID del docente actual
    final currentPersonalId = GlobalMemory.to.institution.idpersona;
    if (idemisor != null) {
      return idemisor == currentPersonalId;
    }

    // Fallback 2: Usar isPersonal como último recurso
    return isPersonal == true;
  }

  /// Determina si esta comunicación fue recibida por el docente/personal
  bool get isRecibido => !isEnviado;

  /// Obtiene la categoría calculada basada en si es enviado o recibido
  /// NOTA: Usa directamente el campo categoria del backend si está disponible
  String get categoriaCalculada {
    // Usar directamente el campo categoria del backend si está disponible
    if (categoria != null && categoria!.isNotEmpty) {
      return categoria!;
    }
    // Fallback al cálculo local
    return isEnviado ? "Enviados" : "Recibidos";
  }

  /// Obtiene el ID de categoría calculado para compatibilidad
  /// IMPORTANTE: Los valores específicos deben coincidir con la configuración del backend
  int get categoriaIdCalculada {
    // Si tenemos idcategoria del backend, usarla directamente
    if (idcategoria != null) {
      return idcategoria!;
    }
    // Fallback: calcular basado en isEnviado
    // NOTA: Estos valores pueden necesitar ajuste según el backend
    return isEnviado ? 2 : 1;
  }

  /// Obtiene el número total de respuestas en el hilo
  int get totalRespuestas => respuestas?.length ?? 0;

  /// Indica si esta comunicación tiene respuestas
  bool get tieneRespuestas => totalRespuestas > 0;

  /// Indica si la comunicación está marcada como vista
  bool get estaVisto {
    // Para comunicaciones de docentes, verificar si hay detalles de vista
    if (comunicacionesDetalle?.isNotEmpty == true) {
      return comunicacionesDetalle!.any((detalle) => detalle.visto == true);
    }
    // Fallback: usar totalVistos si está disponible
    return totalVistos != null && totalVistos! > 0;
  }

  /// Indica si la comunicación tiene archivos adjuntos
  bool get tieneArchivos {
    // Verificar tanto el campo booleano como la lista de archivos detallados
    return (archivos == true) || (archivosDetalle?.isNotEmpty == true);
  }

  // ═══════════════════════════════════════════════════════════════════════════════

  PersonalComunication(
      {this.idEncabezado,
      // this.idperiodo,
      this.idcategoria,
      // this.idtipoComunicacion,
      this.tipoComunicacion,
      this.idforma,
      this.idprioridad,
      // this.idcuandoComunicar,
      this.idemisor,
      // this.idrol,
      this.asunto,
      this.detalle,
      // this.favoritoEncabezado,
      // this.importanteEncabezado,
      // this.fechaComunicacion,
      // this.fechaComunicado,
      this.archivos,
      this.archivosDetalle,
      // this.filtros,
      // this.filtrosEmail,
      this.borrador,
      this.programado,
      this.papelera,
      this.favorito,
      this.importante,
      this.fechaCreacion,
      this.fechaActualizacionEncabezado,
      // this.creadoEncabezado,
      // this.modificadoEncabezado,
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
      // this.idclasificacion,
      // this.clasificacion,
      // this.forma,
      this.prioridad,
      this.emisor,
      // this.rol,
      // this.cuandoComunicar,
      this.fechaProgramacion,
      this.isPersonal,
      this.respuesta,
      this.respuestas,
      this.enviarRespuesta,
      this.vieneDePersonal,
      this.fechaCaducidad});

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
      archivosDetalle: communication?.archivosDetalle ?? archivosDetalle,
      borrador: communication?.borrador ?? borrador,
      programado: communication?.programado ?? programado,
      papelera: communication?.papelera ?? papelera,
      favorito: communication?.favorito ?? favorito,
      importante: communication?.importante ?? importante,
      fechaCreacion: communication?.fechaCreacion ?? fechaCreacion,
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
    );
  }

  static int getNumberFromString(dynamic value) {
    if(value is String) {
      return int.parse(value);
    } else if(value is int) {
      return value;
    } else {
      return 0;
    }
  }

  static String getStringFromDynamic(dynamic value) {
    if(value is String) {
      return value;
    } else if(value is int) {
      return value.toString();
    } else {
      return "";
    }
  }

  static bool getBooleanFromString(dynamic value) {
    if(value is String) {
      return value == "1";
    } else if(value is int && value == 1 || value == 0) {
      return value == 1;
    } else {
      return false;
    }
  }

  factory PersonalComunication.fromIndividualChatItem(
      IndividualChatItem individualChatItem) {
    return PersonalComunication(
      idEncabezado: individualChatItem.idComunicacion,
      idemisor: individualChatItem.idEmisor,
    );
  }

  //factory PersonalComunication.fromComunication(Comunication comunication) {
    //return PersonalComunication(
      //idcategoria: comunication.categoria ?? 0,
      //idEncabezado: comunication.id ?? 0,
      //tipoComunicacion: comunication.tipo ?? "",
      //idforma: comunication. ?? idforma,
      //idprioridad: comunication.idprioridad ?? 0,
      //idemisor: comunication.idEmisor ?? 0,
      //emisor: comunication.emisor ?? "",
      //asunto: comunication.asunto ?? "",
      //detalle: comunication.detalle ?? "",
      //archivos: comunication.archivos,
      //archivosDetalle: communication?.archivosDetalle ?? archivosDetalle,
      //fechaCreacion: comunication.fechaComunicacion ?? DateTime.now(),
      //fechaActualizacionEncabezado: comunication.fe ?? DateTime.now(),
      // estadoEncabezado: comunication.estadoEncabezado ?? true,
      //comunicacionesDetalle: [ComunicacionesDetalle(
      //    receptor: comunication.nombreReceptor,
      //    fotoMatricula: null,
      //    idreceptor2: comunication.idPersonaValidacion, // Esto quizá cause probelmas. Tener en cuenta
      //    receptor2: comunication.nombreReceptor,
      //     cursoParalelo: comunication.,
      //     visto: comunication.visto,
      //    fechaVisto: null,
      //  )],
      //nombreReceptor: comunication.nombreReceptor ?? "",
      // totalReceptores: comunication.totalReceptores ?? 0,
      // totalVistos: comunication.totalVistos ?? 0,
      // totalNoVistos: communication?.totalNoVistos ?? totalNoVistos,
      // totalMovil: communication?.totalMovil ?? totalMovil,
      // totalWeb: communication?.totalWeb ?? totalWeb,
      // categoria: communication?.categoria ?? categoria,
      // prioridad: communication?.prioridad ?? prioridad,
      // fechaProgramacion: communication?.fechaProgramacion ?? fechaProgramacion,
      // respuesta: communication?.respuesta ?? respuesta,
      // respuestas: communication?.respuestas ?? respuestas,
      // enviarRespuesta: communication?.enviarRespuesta ?? enviarRespuesta,
      // fechaCaducidad: communication?.fechaCaducidad ?? fechaCaducidad,
    //);
  //}

  factory PersonalComunication.fromJson(Map<String, dynamic> json) {
    try {
      return PersonalComunication(
        idEncabezado: json["idEncabezado"] ?? json["idencabezado"],
        idcategoria: json["idCategoria"] ?? json["idcategoria"],
        tipoComunicacion: PersonalComunication.getStringFromDynamic(json["tipoComunicacion"] ?? json["tipo_comunicacion"]),
        idforma: json["idForma"] ?? json["idforma"],
        idprioridad: json["idPrioridad"] ?? json["idprioridad"],
        // idcuandoComunicar: json["idcuando_comunicar"],
        idemisor: json["idemisor"],
        // idrol: json["idrol"],
        asunto: PersonalComunication.getStringFromDynamic(json["asunto"]),
        archivosDetalle: json["archivosDetalle"] == null
            ? null
            : List<MyFiles>.from(
                json["archivosDetalle"].map((x) => MyFiles.fromJson(x))),
        detalle: PersonalComunication.getStringFromDynamic(json["detalle"]),
        archivos: json["archivos"],
        borrador: json["borrador"],
        programado: json["programado"],
        papelera: json["papelera"],
        favorito: json["favorito"],
        importante: PersonalComunication.getBooleanFromString(json["importante"]),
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
        nombreReceptor: PersonalComunication.getStringFromDynamic(json["nombreReceptor"]),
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
        emisor: PersonalComunication.getStringFromDynamic(json["emisor"]),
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
        vieneDePersonal: PersonalComunication.getNumberFromString(json["vieneDePersonal"]),
      );
    } catch (e, stackTrace) {
      // Log detallado del error de parsing
      _logger.w('''❌ Error al parsear PersonalComunication: $e
      📍 StackTrace: $stackTrace
      📄 JSON individual: $json''');

      // Re-lanzar la excepción para que sea manejada por el nivel superior
      rethrow;
    }
  }

  /// ✅ VERSIÓN SIMPLIFICADA: Solo interpretar backend
  String get categoriaBackendOnly {
    // Solo usar lo que envía el backend, sin fallbacks
    return categoria ?? 'Sin categoría';
  }

  bool get isEnviadoBackendOnly {
    // Solo interpretar el campo del backend
    return categoria?.toLowerCase().contains('enviado') ?? false;
  }

  bool get isRecibidoBackendOnly {
    // Solo interpretar el campo del backend
    return categoria?.toLowerCase().contains('recibido') ?? false;
  }
}

class ComunicacionesDetalle {
  // String? tipoComunicacion;
  // int? idreceptor;
  String? receptor;
  FotoMatricula? fotoMatricula;
  int? idreceptor2; // Campo requerido por el backend para iniciar chats
  String? receptor2;
  // int? idcurso;
  // int? idcursoparalelo;
  // String? curso;
  String? cursoParalelo;
  // String? paralelo;
  // String? seccion;
  // String? especialidad;
  // bool? estadoMatricula;
  // bool? estadoEstudiante;
  // bool? agendaVirtual;
  bool? visto;
  DateTime? fechaVisto;
  String? vistoPlataforma;
  // bool? favoritoDetalle;
  // bool? importanteDetalle;
  // bool? papeleraDetalle;
  // DateTime? fechaCreacionDetalle;
  // DateTime? fechaActualizacionDetalle;
  // String? creadoDetalle;
  // String? modificadoDetalle;
  // bool? estadoDetalle;

  ComunicacionesDetalle({
    // this.tipoComunicacion,
    // this.idreceptor,
    this.receptor,
    this.fotoMatricula,
    this.idreceptor2, // Campo requerido por backend
    this.receptor2,
    // this.idcurso,
    // this.idcursoparalelo,
    // this.curso,
    this.cursoParalelo,
    // this.paralelo,
    // this.seccion,
    // this.especialidad,
    // this.estadoMatricula,
    // this.estadoEstudiante,
    // this.agendaVirtual,
    this.visto,
    this.fechaVisto,
    this.vistoPlataforma,
    // this.favoritoDetalle,
    // this.importanteDetalle,
    // this.papeleraDetalle,
    // this.fechaCreacionDetalle,
    // this.fechaActualizacionDetalle,
    // this.creadoDetalle,
    // this.modificadoDetalle,
    // this.estadoDetalle,
  });

  factory ComunicacionesDetalle.fromJson(Map<String, dynamic> json) =>
      ComunicacionesDetalle(
        // tipoComunicacion: json["tipo_comunicacion"],
        // idreceptor: json["idreceptor"],
        receptor: PersonalComunication.getStringFromDynamic(json["receptor"]),
        fotoMatricula: json["fotoMatricula"] == null
            ? null
            : FotoMatricula.fromJson(json["fotoMatricula"]),
        idreceptor2: json["idreceptor2"], // Campo requerido por backend
        receptor2: PersonalComunication.getStringFromDynamic(json["receptor2"]),
        // idcurso: json["idcurso"],
        // idcursoparalelo: json["idcursoparalelo"],
        // curso: json["curso"],
        cursoParalelo: PersonalComunication.getStringFromDynamic(json["cursoParalelo"]),
        // paralelo: json["paralelo"],
        // seccion: json["seccion"],
        // especialidad: json["especialidad"],
        // estadoMatricula: json["estado_matricula"],
        // estadoEstudiante: json["estado_estudiante"],
        // agendaVirtual: json["agenda_virtual"],
        visto: json["visto"],
        fechaVisto: json["fechaVisto"] == null
            ? null
            : DateTime.tryParse(json["fechaVisto"]),
        vistoPlataforma: PersonalComunication.getStringFromDynamic(json["vistoPlataforma"]),
        // favoritoDetalle: json["favorito_detalle"],
        // importanteDetalle: json["importante_detalle"],
        // papeleraDetalle: json["papelera_detalle"],
        // fechaCreacionDetalle:
        //     json["fecha_creacion_detalle"] == null ? null : DateTime.parse(json["fecha_creacion_detalle"]),
        // fechaActualizacionDetalle:
        //     json["fecha_actualizacion_detalle"] == null ? null : DateTime.parse(json["fecha_actualizacion_detalle"]),
        // creadoDetalle: json["creado_detalle"],
        // modificadoDetalle: json["modificado_detalle"],
        // estadoDetalle: json["estado_detalle"],
      );

  // Map<String, dynamic> toJson() => {
  //       "tipo_comunicacion": tipoComunicacion,
  //       "idreceptor": idreceptor,
  //       "receptor": receptor,
  //       "foto_matricula": fotoMatricula?.toJson(),
  //       "idreceptor2": idreceptor2,
  //       "receptor2": receptor2,
  //       "idcurso": idcurso,
  //       "idcursoparalelo": idcursoparalelo,
  //       "curso": curso,
  //       "paralelo": paralelo,
  //       "seccion": seccion,
  //       "especialidad": especialidad,
  //       "estado_matricula": estadoMatricula,
  //       "estado_estudiante": estadoEstudiante,
  //       "agenda_virtual": agendaVirtual,
  //       "visto": visto,
  //       "fecha_visto": fechaVisto?.toIso8601String(),
  //       "favorito_detalle": favoritoDetalle,
  //       "importante_detalle": importanteDetalle,
  //       "papelera_detalle": papeleraDetalle,
  //       "fecha_creacion_detalle": fechaCreacionDetalle?.toIso8601String(),
  //       "fecha_actualizacion_detalle": fechaActualizacionDetalle?.toIso8601String(),
  //       "creado_detalle": creadoDetalle,
  //       "modificado_detalle": modificadoDetalle,
  //       "estado_detalle": estadoDetalle,
  //     };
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
        nuevoNombre: PersonalComunication.getStringFromDynamic(json["nuevo_nombre"]),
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

final formaValues =
    EnumValues({"GRUPAL": Forma.grupal, "INDIVIDUAL": Forma.individual});

// class EnumValues<T> {
//   Map<String, T> map;
//   late Map<T, String> reverseMap;

//   EnumValues(this.map);

//   Map<T, String> get reverse {
//     reverseMap = map.map((k, v) => MapEntry(v, k));
//     return reverseMap;
//   }
// }
