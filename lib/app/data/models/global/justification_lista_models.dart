import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('JustificationListaModels');

/// Modelos para la estructura compleja del campo "lista" en justificaciones
/// 
/// Basado en la lógica JavaScript del frontend para construir 
/// la estructura de datos de justificaciones por fecha y clase
class JustificationListaItem {
  final String fecha;
  final int idEstadoJustificacion;
  final List<JustificationClase> justificaciones;
  final String observacion;
  final bool estado;
  final String estadoJustificacionNombre;

  JustificationListaItem({
    required this.fecha,
    this.idEstadoJustificacion = 1, // Pendiente = 1
    required this.justificaciones,
    this.observacion = '',
    this.estado = true,
    this.estadoJustificacionNombre = 'Pendiente',
  });

  /// Convierte a Map para envío en FormData
  Map<String, dynamic> toJson() {
    return {
      'fecha': fecha,
      'idEstadoJustificacion': idEstadoJustificacion,
      'justificaciones': justificaciones.map((j) => j.toJson()).toList(),
      'observacion': observacion,
      'estado': estado,
      'estadoJustificacionNombre': estadoJustificacionNombre,
    };
  }

  factory JustificationListaItem.fromJson(Map<String, dynamic> json) {
    return JustificationListaItem(
      fecha: json['fecha'] as String,
      idEstadoJustificacion: json['idEstadoJustificacion'] as int? ?? 1, // Default 0 si null
      justificaciones: (json['justificaciones'] as List<dynamic>?)
          ?.map((j) => JustificationClase.fromJson(j as Map<String, dynamic>))
          .toList() ?? [],
      observacion: json['observacion'] as String? ?? '',
      estado: json['estado'] as bool? ?? true,
      estadoJustificacionNombre: json['estadoJustificacionNombre'] as String? ?? 'Pendiente',
    );
  }

  @override
  String toString() {
    return '''
JustificationListaItem:
  • Fecha: $fecha
  • Estado: $estadoJustificacionNombre
  • Clases: ${justificaciones.length}
    ''';
  }
}

class JustificationClase {
  final int idClase;
  final List<JustificationHora> horas;

  JustificationClase({
    required this.idClase,
    required this.horas,
  });

  /// Convierte a Map para envío en FormData
  Map<String, dynamic> toJson() {
    return {
      'idClase': idClase,
      'horas': horas.map((h) => h.toJson()).toList(),
    };
  }


/// Crea una instancia desde un Map
  factory JustificationClase.fromJson(Map<String, dynamic> json) {
    return JustificationClase(
      idClase: json['idClase'] is String ? int.parse(json['idClase']) : json['idClase'] as int, // Manejar String/int
      horas: (json['horas'] as List<dynamic>?)
          ?.map((h) => JustificationHora.fromJson(h as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

}

class JustificationHora {
  final String dia;
  final String idDia;
  final String idHora;
  final int idEstadoJustificacion;
  final String observacion;
  final String estadoJustificacionNombre;
  final String hora;
  final String horaInicio;
  final String horaFin;
  final int ordenHora;
  final int ordenDia;

  JustificationHora({
    required this.dia,
    required this.idDia,
    required this.idHora,
    this.idEstadoJustificacion = 1, // Pendiente por defecto
    this.observacion = '',
    this.estadoJustificacionNombre = 'Pendiente',
    required this.hora,
    required this.horaInicio,
    required this.horaFin,
    required this.ordenHora,
    required this.ordenDia,
  });

  /// Convierte a Map para envío en FormData
  Map<String, dynamic> toJson() {
    return {
      'dia': dia,
      'idDia': _safeParseInt(idDia, 'idDia'),
      'idHora': _safeParseInt(idHora, 'idHora'),
      'idEstadoJustificacion': idEstadoJustificacion,
      'observacion': observacion,
      'estadoJustificacionNombre': estadoJustificacionNombre,
      'hora': hora,
      'horaInicio': horaInicio,
      'horaFin': horaFin,
      'ordenHora': ordenHora,
      'ordenDia': ordenDia,
    };
  }

  /// Conversión de string a int
  int _safeParseInt(String value, String fieldName) {
    try {
      return int.parse(value);
    } catch (e) {
      logger.w('⚠️ Error parseando $fieldName: "$value", usando 0 como fallback. Error: $e');
      return 0;
    }
  }

  /// Crea una instancia desde un Map
  factory JustificationHora.fromJson(Map<String, dynamic> json) {
    return JustificationHora(
      dia: json['dia'] as String,
      idDia: json['idDia'] as String,
      idHora: json['idHora'] as String,
      idEstadoJustificacion: json['idEstadoJustificacion'] as int? ?? 1, // Default 1 si null
      observacion: json['observacion'] as String? ?? '',
      estadoJustificacionNombre: json['estadoJustificacionNombre'] as String? ?? 'Pendiente',
      hora: json['hora'] as String,
      horaInicio: json['horaInicio'] as String,
      horaFin: json['horaFin'] as String,
      ordenHora: json['ordenHora'] as int,
      ordenDia: json['ordenDia'] as int,
    );
  }

  @override
  String toString() {
    return '''
JustificationHora:
  • Día: $dia
  • Hora: $hora ($horaInicio - $horaFin)
  • Estado: $estadoJustificacionNombre
    ''';
  }
}

/// Builder para construir la lista de justificaciones
/// Replica la lógica JavaScript del frontend
class JustificationListaBuilder {
  
  /// Construye la lista de justificaciones basada en el tipo y fechas seleccionadas
  /// 
  /// [fechasSeleccionadas] Array de fechas en formato 'YYYY-MM-DD'
  /// [tipoJustificacion] 1 = Por día, 2 = Por clase específica
  /// [clasesInfo] Información de clases con horarios
  /// [claseSeleccionada] ID de clase específica (solo para tipo 2)
  static List<JustificationListaItem> buildLista({
    required List<String> fechasSeleccionadas,
    required int tipoJustificacion,
    required List<ClaseInfo> clasesInfo,
    String? claseSeleccionada,
  }) {
    List<JustificationListaItem> registro = [];

    for (String fecha in fechasSeleccionadas) {
      // Obtener día de la semana (0=domingo, 1=lunes, etc)
      DateTime fechaDateTime = DateTime.parse(fecha);
      int numeroDia = fechaDateTime.weekday == 7 ? 0 : fechaDateTime.weekday; // Convertir domingo

      List<JustificationClase> justificacionesNuevas = [];

      if (tipoJustificacion == 1) {
        // Justificación por día - todas las clases que tengan horarios en este día
        for (ClaseInfo clase in clasesInfo) {
          List<JustificationHora> horas = _buildHorasForClase(
            clase: clase,
            numeroDia: numeroDia,
            includeAllHours: true,
          );

          if (horas.isNotEmpty) {
            justificacionesNuevas.add(JustificationClase(
              idClase: clase.id, // Sin .toString() para mantener como int
              horas: horas,
            ));
          }
        }
      } else if (tipoJustificacion == 2) {

        if (claseSeleccionada != null) {
          ClaseInfo? claseEspecifica;
          try {
            claseEspecifica = clasesInfo.firstWhere(
              (c) => c.id.toString() == claseSeleccionada
            );
          } catch (e) {
            claseEspecifica = null;
          }

          if (claseEspecifica != null) {
            List<JustificationHora> horas = _buildHorasForClase(
              clase: claseEspecifica,
              numeroDia: numeroDia,
              includeAllHours: true,
            );

            if (horas.isNotEmpty) {
              justificacionesNuevas.add(JustificationClase(
                idClase: claseEspecifica.id, // Sin .toString() para mantener como int
                horas: horas,
              ));
            }
          }
        } else {
          logger.i('❌ No hay clase seleccionada para tipo 2');
        }
      }

      // Solo agregar si hay justificaciones válidas para esta fecha
      logger.i('📊 Justificaciones encontradas para $fecha: ${justificacionesNuevas.length}');
      if (justificacionesNuevas.isNotEmpty) {
        registro.add(JustificationListaItem(
          fecha: fecha,
          idEstadoJustificacion: 1,
          justificaciones: justificacionesNuevas,
          observacion: '',
          estado: true,
          estadoJustificacionNombre: 'Pendiente',
        ));
      } else {
        logger.i('❌ Fecha $fecha omitida (sin clases válidas)');
      }
    }

    return registro;
  }

  /// Construye las horas de justificación para una clase específica en un día
  static List<JustificationHora> _buildHorasForClase({
    required ClaseInfo clase,
    required int numeroDia,
    required bool includeAllHours,
  }) {
    List<JustificationHora> horas = [];

    // Filtrar horarios que corresponden al día específico
    List<HorarioInfo> horariosDelDia = clase.horarios
        .where((h) => h.numeroDia == numeroDia)
        .toList();

    for (HorarioInfo horario in horariosDelDia) {
      horas.add(JustificationHora(
        dia: horario.dia,
        idDia: horario.idDia.toString(),
        idHora: horario.idHora.toString(),
        idEstadoJustificacion: 1,
        observacion: '',
        estadoJustificacionNombre: 'Pendiente',
        hora: horario.hora,
        horaInicio: horario.horaInicio,
        horaFin: horario.horaFin,
        ordenHora: horario.ordenHora,
        ordenDia: horario.ordenDia,
      ));
    }

    return horas;
  }
}
