import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/global/comunication-card/implementations/representative_comunication_adapter.dart';
import 'package:elize/app/modules/global/comunication-card/implementations/unified_comunication_card.dart';
import 'package:flutter/material.dart';

/// Ejemplo de cómo integrar el adaptador y el widget unificado
/// en el controlador existente de comunicaciones del representante.
class RepresentativeComunicationExample {
  /// Ejemplo: Convertir lista de comunicaciones a adaptadores
  static List<RepresentativeComunicationAdapter> convertToAdapters(
      List<Comunication> comunicaciones) {
    return RepresentativeComunicationAdapter.fromList(comunicaciones);
  }

  /// Ejemplo: Widget builder para ListView
  static Widget buildComunicationItem({
    required Comunication comunication,
    required VoidCallback onTap,
    VoidCallback? onChatTap,
  }) {
    return ComunicationCardFactory.forRepresentative(
      comunication: comunication,
      onTap: onTap,
      onChatTap: onChatTap,
      showTags: true,
    );
  }

  /// Ejemplo: Filtrar comunicaciones usando la interface común
  static List<RepresentativeComunicationAdapter> filterByPriority(
    List<RepresentativeComunicationAdapter> adapters,
    String priority,
  ) {
    return adapters
        .where((adapter) =>
            adapter.prioridad?.toLowerCase() == priority.toLowerCase())
        .toList();
  }

  /// Ejemplo: Filtrar comunicaciones no leídas
  static List<RepresentativeComunicationAdapter> filterUnread(
    List<RepresentativeComunicationAdapter> adapters,
  ) {
    return adapters.where((adapter) => !adapter.estaVisto).toList();
  }

  /// Ejemplo: Filtrar comunicaciones con chat disponible
  static List<RepresentativeComunicationAdapter> filterWithChat(
    List<RepresentativeComunicationAdapter> adapters,
  ) {
    return adapters.where((adapter) => adapter.hayRespuesta).toList();
  }

  /// Ejemplo: Agrupar por prioridad
  static Map<String, List<RepresentativeComunicationAdapter>> groupByPriority(
    List<RepresentativeComunicationAdapter> adapters,
  ) {
    final groups = <String, List<RepresentativeComunicationAdapter>>{};

    for (final adapter in adapters) {
      final priority = adapter.prioridad ?? 'normal';
      groups.putIfAbsent(priority, () => []).add(adapter);
    }

    return groups;
  }

  /// Ejemplo: Construir lista agrupada por prioridad
  static List<Widget> buildGroupedList(
    List<RepresentativeComunicationAdapter> adapters, {
    required Function(Comunication) onTap,
    required Function(Comunication)? onChatTap,
  }) {
    final widgets = <Widget>[];
    final groups = groupByPriority(adapters);

    // Orden de prioridades
    final priorityOrder = ['urgente', 'preocupante', 'normal'];

    for (final priority in priorityOrder) {
      final items = groups[priority];
      if (items == null || items.isEmpty) continue;

      // Header del grupo
      widgets.add(
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            '${priority.toUpperCase()} (${items.length})',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

      // Items del grupo
      for (final adapter in items) {
        widgets.add(
          UnifiedComunicationCard(
            comunication: adapter,
            onTap: () => onTap(adapter.originalModel),
            onChatTap: adapter.hayRespuesta
                ? () => onChatTap?.call(adapter.originalModel)
                : null,
          ),
        );
      }
    }

    return widgets;
  }
}

/*
EJEMPLO DE INTEGRACIÓN EN EL CONTROLADOR EXISTENTE:

```dart
// En ComunicationsController:

class ComunicationsController extends GetxController {
  // Variables existentes...
  final comunications = <Comunication>[].obs;
  
  // Nueva variable para adaptadores
  final comunications_adapters = <RepresentativeComunicationAdapter>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    getComunications();
  }
  
  // Método existente modificado
  Future<void> getComunications() async {
    try {
      isLoading.value = true;
      
      // Lógica existente para obtener comunicaciones...
      final response = await comunicationProvider.getComunications(...);
      
      if (response.ok) {
        comunications.value = response.datos ?? [];
        
        // Nueva línea: convertir a adaptadores
        comunications_adapters.value = RepresentativeComunicationExample
            .convertToAdapters(comunications);
      }
    } finally {
      isLoading.value = false;
    }
  }
  
  // Nuevos métodos usando adaptadores
  List<RepresentativeComunicationAdapter> get unreadComunications =>
      RepresentativeComunicationExample.filterUnread(comunications_adapters);
  
  List<RepresentativeComunicationAdapter> get urgentComunications =>
      RepresentativeComunicationExample.filterByPriority(
          comunications_adapters, 'urgente');
  
  List<RepresentativeComunicationAdapter> get chatAvailableComunications =>
      RepresentativeComunicationExample.filterWithChat(comunications_adapters);
  
  // Métodos existentes sin cambios
  void goToDetail(Comunication comunication) { ... }
  void goToChat(Comunication comunication) { ... }
}
```

EJEMPLO DE USO EN LA VISTA:

```dart
// En ComunicationsView:

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      
      return ListView.builder(
        itemCount: controller.comunications_adapters.length,
        itemBuilder: (context, index) {
          final adapter = controller.comunications_adapters[index];
          
          return UnifiedComunicationCard(
            comunication: adapter,
            onTap: () => controller.goToDetail(adapter.originalModel),
            onChatTap: adapter.hayRespuesta 
              ? () => controller.goToChat(adapter.originalModel)
              : null,
          );
        },
      );
    }),
  );
}

// O usar el factory:
return ComunicationCardFactory.forRepresentative(
  comunication: controller.comunications[index],
  onTap: () => controller.goToDetail(controller.comunications[index]),
  onChatTap: () => controller.goToChat(controller.comunications[index]),
);
```

VENTAJAS DE ESTA INTEGRACIÓN:

✅ Migración gradual: Se puede usar junto al código existente
✅ Sin breaking changes: Los métodos existentes siguen funcionando
✅ Funcionalidad añadida: Nuevos filtros y agrupaciones disponibles
✅ Widgets reutilizables: El mismo widget funciona para personal
✅ Código más limpio: Lógica de UI separada del controlador
✅ Fácil testing: Los adaptadores son fáciles de probar
✅ Extensible: Fácil agregar nuevas funcionalidades
*/
