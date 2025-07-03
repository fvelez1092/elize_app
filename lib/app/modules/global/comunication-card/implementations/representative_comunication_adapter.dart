import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/global/comunication-card/interfaces/comunication_interface.dart';

/// Adaptador que implementa ComunicationInterface para el modelo Comunication del representante.
///
/// Esta clase actúa como un puente entre el modelo específico del representante
/// y la interface común, permitiendo que el widget reutilizable funcione con ambos perfiles.
class RepresentativeComunicationAdapter implements ComunicationInterface {
  final Comunication _comunication;

  RepresentativeComunicationAdapter(this._comunication);

  // === IMPLEMENTACIÓN DE PROPIEDADES COMUNES ===

  @override
  int? get id => _comunication.id;

  @override
  int? get idemisor => _comunication.idEmisor;

  @override
  String? get asunto => _comunication.asunto;

  @override
  String? get detalle => _comunication.detalle;

  @override
  String? get tipoComunicacion => _comunication.tipo;

  @override
  String? get prioridad {
    // Convertir enum a string para mantener compatibilidad
    return _comunication.prioridadComunicacion?.name ?? 'normal';
  }

  @override
  int? get idprioridad {
    // Mapear enum a ID numérico
    switch (_comunication.prioridadComunicacion) {
      case PrioridadComunicacion.normal:
        return 1;
      case PrioridadComunicacion.preocupante:
        return 2;
      case PrioridadComunicacion.urgente:
        return 3;
      case null:
        return null;
    }
  }

  @override
  dynamic get archivos => _comunication.archivos;

  @override
  bool? get respuesta => _comunication.respuesta;

  @override
  List<dynamic>? get respuestas => _comunication.respuestas;

  @override
  bool? get enviarRespuesta => _comunication.enviarRespuesta;

  @override
  DateTime? get fechaCaducidad => _comunication.fechaCaducidad;

  // === IMPLEMENTACIÓN DE MÉTODOS AUXILIARES ===

  @override
  bool get hayArchivos {
    if (_comunication.archivos == null) return false;
    if (_comunication.archivos is bool) {
      return _comunication.archivos as bool;
    }
    if (_comunication.archivos is List) {
      return (_comunication.archivos as List).isNotEmpty;
    }
    return false;
  }

  @override
  bool get hayRespuesta {
    return _comunication.respuesta == true;
  }

  // === PROPIEDADES ESPECÍFICAS DEL REPRESENTANTE ===
  // Estas no están en la interface pero pueden ser accedidas directamente

  /// Nombre del emisor (específico del representante)
  String? get emisor => _comunication.emisor;

  /// Fecha de comunicación (específico del representante)
  DateTime? get fechaComunicacion => _comunication.fechaComunicacion;

  /// Prioridad como enum (específico del representante)
  PrioridadComunicacion? get prioridadComunicacion =>
      _comunication.prioridadComunicacion;

  /// Estado de visto (específico del representante)
  bool? get visto => _comunication.visto;

  /// Acceso al modelo original para casos específicos
  Comunication get originalModel => _comunication;

  // === MÉTODOS AUXILIARES ESPECÍFICOS ===

  /// Verifica si la comunicación fue vista
  bool get estaVisto => _comunication.visto == true;

  /// Obtiene el color de prioridad según el enum
  String get colorPrioridad {
    switch (_comunication.prioridadComunicacion) {
      case PrioridadComunicacion.urgente:
        return '#FF5722'; // Rojo
      case PrioridadComunicacion.preocupante:
        return '#FF9800'; // Naranja
      case PrioridadComunicacion.normal:
      case null:
        return '#9E9E9E'; // Gris
    }
  }

  /// Verifica si es una comunicación urgente
  bool get esUrgente =>
      _comunication.prioridadComunicacion == PrioridadComunicacion.urgente;

  /// Verifica si es una comunicación preocupante
  bool get esPreocupante =>
      _comunication.prioridadComunicacion == PrioridadComunicacion.preocupante;

  /// Obtiene la fecha formateada para mostrar
  String get fechaFormateada {
    if (_comunication.fechaComunicacion == null) return '';
    final fecha = _comunication.fechaComunicacion!;
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  /// Factory constructor para crear desde JSON
  factory RepresentativeComunicationAdapter.fromJson(
      Map<String, dynamic> json) {
    return RepresentativeComunicationAdapter(Comunication.fromJson(json));
  }

  /// Factory constructor para crear desde lista
  static List<RepresentativeComunicationAdapter> fromList(
      List<Comunication> comunicaciones) {
    return comunicaciones
        .map((com) => RepresentativeComunicationAdapter(com))
        .toList();
  }
}

/*
VENTAJAS DE ESTE ADAPTADOR:

=== CUMPLE CON LA INTERFACE COMÚN ===
✅ Implementa todas las propiedades requeridas por ComunicationInterface
✅ Permite usar el widget comunication_card_widget sin modificaciones
✅ Mantiene compatibilidad con widgets reutilizables

=== PRESERVA FUNCIONALIDAD ESPECÍFICA ===
✅ Expone propiedades específicas del representante (emisor, visto, fechaComunicacion)
✅ Mantiene acceso al modelo original para casos especiales
✅ Agrega métodos auxiliares específicos del contexto

=== FACILITA MIGRACIÓN ===
✅ No requiere cambios en modelos existentes
✅ Permite migración gradual a widgets comunes
✅ Mantiene compatibilidad hacia atrás

=== EJEMPLO DE USO ===
```dart
// En el controlador:
final adapter = RepresentativeComunicationAdapter(comunication);

// En el widget:
ComunicationCardWidget(
  comunication: adapter, // Usa la interface común
  onTap: () => navigateToDetail(adapter.originalModel),
)

// Para funcionalidad específica:
if (adapter.esUrgente) {
  // Lógica específica para urgentes
}
```
*/
