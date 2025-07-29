// To parse this JSON data, do
//
//     final notificationResponseModel = notificationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/utils/utils.dart';

NotificationResponseModel notificationResponseModelFromJson(String str) =>
    NotificationResponseModel.fromJson(json.decode(str));

// String notificationResponseModelToJson(NotificationResponseModel data) => json.encode(data.toJson());

class NotificationResponseModel {
  NotificationResponseModel({
    required this.ok,
    required this.tab,
    this.idpersonaEstudiante,
    this.idpersonaRepresentante,
    this.idpersona,
    this.idEmisor,
    this.idRol,
    this.idPersonaValidacion,
    this.nombreChatPartner,
    required this.idAccessType,
    required this.comunicacionBidireccional,
    required this.datos,
  });

  bool ok;
  Tab tab;
  int? idpersonaEstudiante;
  int? idpersonaRepresentante;
  int? idpersona;
  int? idPersonaValidacion;
  int? idRol;
  int? idEmisor;
  int idAccessType;
  String? nombreChatPartner;
  bool comunicacionBidireccional;
  dynamic datos;

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) =>
      NotificationResponseModel(
        ok: json["ok"],
        tab: tapValues.map[json["tab"]]!,
        // FIX: Conversión segura de String a int
        idpersonaEstudiante: NotificationResponseModel._parseToInt(json["idPersonaEstudiante"]) 
                          ?? NotificationResponseModel._parseToInt(json["idpersona_estudiante"]),
        idpersonaRepresentante: NotificationResponseModel._parseToInt(json["idpersona_representante"]) 
                          ?? NotificationResponseModel._parseToInt(json["idPersonaRepresentante"]),
        idpersona: NotificationResponseModel._parseToInt(json["idpersona"]),
        idEmisor: NotificationResponseModel._parseToInt(json["idEmisor"]),
        idPersonaValidacion: NotificationResponseModel._parseToInt(json["idPersonaValidacion"]),
        idRol: NotificationResponseModel._parseToInt(json["idrol"]),
        idAccessType: NotificationResponseModel._parseToInt(json["idTipoAcceso"]) ?? 0, // Requerido, usar 0 como default
        comunicacionBidireccional: json["comunicacionBidireccional"] ?? false,
        datos: tapValues.map[json["tab"]]! == Tab.comunicacion
            ? json["idPersonaEstudiante"] != null
                ? PersonalComunication.fromJson(json["datos"])
                : Comunication.fromJson(json["datos"]) // Aquí hice un cambio
            : Datos.fromJson(json["datos"]),
        nombreChatPartner: json["nombreChatPartner"] ?? "",
      );

  /// Convierte de forma segura un valor dinámico a int
  /// 
  /// [value] El valor a convertir (puede ser String, int, o null)
  /// 
  /// Returns: int? - El valor convertido o null si no se puede convertir
  static int? _parseToInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

  // Map<String, dynamic> toJson() => {
  //       "ok": ok,
  //       "tab": tapValues.reverse[tab],
  //       "idpersona_estudiante": idpersonaEstudiante,
  //       "id_tipo_acceso": idAccessType,
  //       "datos": datos.toJson(),
  //     };

  /// Método toString personalizado para mostrar todos los campos de manera legible
  /// 
  /// Permite hacer print("$notificationResponse") y ver toda la información
  @override
  String toString() {
    return '''
╔══════════════════════════════════════════════════════════════════════════════
║ 🔔 NOTIFICATION RESPONSE MODEL
╠══════════════════════════════════════════════════════════════════════════════
║ ✅ OK: $ok
║ 📋 TAB: ${tab.toString().split('.').last} (${tab.toString()})
║ 👤 ID Persona Estudiante: ${idpersonaEstudiante ?? 'N/A'}
║ 🏠 ID Representante: ${idpersonaRepresentante ?? 'N/A'}
║ 👥 ID Persona: ${idpersona ?? 'N/A'}
║ 🔑 ID Rol: ${idRol ?? 'N/A'}
║ 🔑 ID Persona Validación: ${idPersonaValidacion ?? 'N/A'}
║ 📧 ID Emisor: ${idEmisor ?? 'N/A'}
║ 🚪 ID Access Type: $idAccessType
║ 💬 Comunicación Bidireccional: ${comunicacionBidireccional ? 'SÍ' : 'NO'}
║ 📊 Tipo de Datos: ${datos.runtimeType}
║ 💬 Nombre del Chat Partner: $nombreChatPartner ?? "N/A"
╠══════════════════════════════════════════════════════════════════════════════
║ 📄 DATOS CONTENIDOS:
╚══════════════════════════════════════════════════════════════════════════════
${_formatDatos()}
''';
  }

  /// Formatea los datos contenidos según su tipo
  String _formatDatos() {
    if (datos == null) {
      return '   ❌ No hay datos disponibles';
    }
    
    // Si es PersonalComunication
    if (datos is PersonalComunication) {
      final personal = datos as PersonalComunication;
      return '''   💼 COMUNICACIÓN PERSONAL:
   • ID Encabezado: ${personal.idEncabezado ?? 'N/A'}
   • Asunto: "${personal.asunto ?? 'Sin asunto'}"
   • Emisor: ${personal.emisor ?? 'N/A'}
   • Tipo: ${personal.tipoComunicacion ?? 'N/A'}
   • ¿Es Personal?: ${personal.isPersonal == true ? 'SÍ' : 'NO'}
   • Total Respuestas: ${personal.respuestas?.length ?? 0}
   • Fecha Creación: ${personal.fechaCreacion?.toString() ?? 'N/A'}''';
    }
    
    // Si es Comunication (representantes)
    if (datos is Comunication) {
      final comunication = datos as Comunication;
      return '''   🏢 COMUNICACIÓN REPRESENTANTE:
   • ID: ${comunication.id ?? 'N/A'}
   • Asunto: "${comunication.asunto ?? 'Sin asunto'}"
   • Emisor: ${comunication.emisor ?? 'N/A'}
   • ID Emisor: ${comunication.idEmisor ?? 'N/A'}
   • ID Persona Validación: ${comunication.idPersonaValidacion ?? 'N/A'}
   • Tipo: ${comunication.tipo ?? 'N/A'}
   • ¿Visto?: ${comunication.visto == true ? 'SÍ' : 'NO'}
   • Total Respuestas: ${comunication.respuestas?.length ?? 0}
   • Fecha Comunicación: ${comunication.fechaComunicacion?.toString() ?? 'N/A'}''';
    }
    
    // Si es Datos (otros tipos)
    if (datos is Datos) {
      return datos.toString();
    }
    
    // Fallback para otros tipos
    return '''   ❓ TIPO DESCONOCIDO: ${datos.runtimeType}
   • Contenido: ${datos.toString()}''';
  }
}

class Datos {
  Datos({
    required this.id,
    required this.asunto,
    required this.contenido,
    required this.tipoComunicacion,
    required this.prioridadComunicacion,
    required this.comunicado,
    required this.fechaComunicacion,
    required this.tab,
    required this.archivos,
  });

  int id;

  String asunto;
  String contenido;
  String tipoComunicacion;
  PrioridadComunicacion prioridadComunicacion;
  String comunicado;
  DateTime fechaComunicacion;
  Tab tab;
  List<MyFiles> archivos;

  factory Datos.fromJson(Map<String, dynamic> json) => Datos(
        id: json["id"],
        asunto: json["asunto"],
        contenido: json["contenido"],
        tipoComunicacion: json["tipo_comunicacion"],
        prioridadComunicacion:
            prioridadComunicacionValues.map[json["prioridad_comunicacion"]]!,
        comunicado: json["comunicado"],
        fechaComunicacion: DateTime.parse(json["fecha_comunicacion"]),
        tab: tapValues.map[json["tab"]]!,
        archivos: json["archivos"] != null && json["archivos"].isNotEmpty
            ? List<MyFiles>.from(
                json["archivos"].map((x) => MyFiles.fromJson(x)))
            : [],
        // archivosUrl: json["archivosUrl"]!=null && json["archivosUrl"].isNotEmpty
        //     ? filesFromJson(json["archivosUrl"])
        //     : [],
      );

  /// Método toString personalizado para la clase Datos
  @override
  String toString() {
    return '''   📊 DATOS GENERALES:
   • ID: $id
   • Asunto: "$asunto"
   • Contenido: "$contenido"
   • Tipo Comunicación: $tipoComunicacion
   • Prioridad: ${prioridadComunicacion.toString().split('.').last}
   • Comunicado: "$comunicado"
   • Fecha: ${fechaComunicacion.toString()}
   • Tab: ${tab.toString().split('.').last}
   • Archivos: ${archivos.length} archivo(s)''';
  }
}

/// Enum para los tipos de notificaciones
/// 
/// Puede ser:
/// - colecturia: Ver colecturia
/// - comunicacion: Ver comunicacion
/// - actividad: Ver actividad
/// - calendario: Ver calendario
enum Tab { colecturia, comunicacion, actividad, calendario }

final tapValues = EnumValues({
  "ver_comunicacion": Tab.comunicacion,
  "ver_comunicacion_bidireccional": Tab.comunicacion,
  "ver_colecturia": Tab.colecturia,
  "ver_actividad": Tab.actividad,
  "ver_calendario": Tab.calendario
});
