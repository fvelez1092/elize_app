import 'package:elize/app/modules/global/comunication-card/interfaces/comunication_interface.dart';
import 'package:flutter/material.dart';

/// Interface abstracta para widgets de etiquetas (tags) de comunicaciones.
///
/// Esta interface define el contrato común para todos los tipos de etiquetas que se pueden
/// mostrar en las tarjetas de comunicación, como etiquetas de estado, prioridad, categoría, etc.
///
/// Propósito:
/// - Estandarizar la creación de etiquetas visuales para comunicaciones
/// - Permitir diferentes implementaciones de tags con comportamientos específicos
/// - Facilitar la reutilización de componentes de etiquetas entre diferentes vistas
/// - Mantener consistencia visual en toda la aplicación
abstract class TagComunicationInterface extends StatelessWidget {
  /// La comunicación asociada a esta etiqueta
  final ComunicationInterface comunication;

  /// Texto a mostrar en la etiqueta
  final String text;

  /// Si la etiqueta está seleccionada/activa
  final bool isSelected;

  /// Color personalizado para la etiqueta (opcional)
  final Color? customColor;

  /// Tamaño de la etiqueta
  final TagSize size;

  /// Callback cuando se toca la etiqueta
  final VoidCallback? onTap;

  /// === PROPIEDADES PARA TAGS DINÁMICOS DESDE BACKEND ===

  /// ID único del tag (para identificación desde backend)
  final String? tagId;

  /// Tipo de tag (para aplicar estilos específicos)
  final TagType? tagType;

  /// Icono opcional para la etiqueta
  final IconData? icon;

  /// Tooltip o descripción adicional
  final String? tooltip;

  /// Si el tag es configurable por el usuario
  final bool isCustomizable;

  /// Metadatos adicionales desde el backend
  final Map<String, dynamic>? metadata;

  const TagComunicationInterface({
    super.key,
    required this.comunication,
    required this.text,
    this.isSelected = false,
    this.customColor,
    this.size = TagSize.medium,
    this.onTap,
    this.tagId,
    this.tagType,
    this.icon,
    this.tooltip,
    this.isCustomizable = false,
    this.metadata,
  });

  // === MÉTODOS AUXILIARES COMUNES ===

  /// Obtiene el color de fondo basado en el estado de selección
  Color getBackgroundColor() {
    if (customColor != null) return customColor!;
    return isSelected ? Colors.blue : Colors.grey.shade200;
  }

  /// Obtiene el color del texto basado en el estado
  Color getTextColor() {
    return isSelected ? Colors.white : Colors.black87;
  }

  /// Obtiene el padding basado en el tamaño
  EdgeInsets getPadding() {
    switch (size) {
      case TagSize.small:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      case TagSize.medium:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      case TagSize.large:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    }
  }

  /// Obtiene el tamaño de fuente basado en el tamaño del tag
  double getFontSize() {
    switch (size) {
      case TagSize.small:
        return 10;
      case TagSize.medium:
        return 12;
      case TagSize.large:
        return 14;
    }
  }

  // === MÉTODOS ABSTRACTOS QUE DEBEN IMPLEMENTAR LAS CLASES HIJAS ===

  /// Construye el widget de la etiqueta
  @override
  Widget build(BuildContext context);

  /// Maneja el evento de toque en la etiqueta
  void onTagTap() {
    onTap?.call();
  }
}

/// Enum para definir los tamaños disponibles de las etiquetas
enum TagSize {
  small,
  medium,
  large,
}

/// Enum para definir los tipos de tags dinámicos
enum TagType {
  status,
  priority,
  category,
  action,
  custom,
}

/*
CASOS DE USO PARA TagComunicationInterface:

=== TIPOS DE ETIQUETAS COMUNES ===
1. StatusTag - Estado de la comunicación (Nuevo, Leído, Enviado, etc.)
2. PriorityTag - Prioridad (Normal, Urgente, Preocupante)
3. CategoryTag - Categoría de comunicación (General, Administrativa, etc.)
4. FilterTag - Para filtros de búsqueda/selección
5. ActionTag - Para acciones específicas (Responder, Reenviar, etc.)

=== IMPLEMENTACIONES ESPECÍFICAS POR PERFIL ===
- REPRESENTANTE: StatusTag, PriorityTag, ResponseTag
- PERSONAL: CategoryTag, DraftTag, ScheduledTag, FavoriteTag, ImportantTag

=== VENTAJAS DE ESTA INTERFACE ===
- Consistencia visual entre diferentes tipos de etiquetas
- Reutilización de lógica común (colores, tamaños, padding)
- Fácil extensión para nuevos tipos de etiquetas
- Mantenimiento centralizado del comportamiento base
- Flexibilidad para personalizar cada implementación específica

=== MÉTODOS/PROPIEDADES NO IMPLEMENTADOS (ESPECÍFICOS) ===
Cada implementación concreta puede agregar:
- Lógica específica de validación
- Animaciones personalizadas  
- Estilos únicos por tipo de etiqueta
- Comportamientos de interacción específicos
- Integración con estados globales o providers
*/
