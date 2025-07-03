import 'package:flutter/material.dart';
import 'package:elize/app/modules/global/comunication-card/interfaces/comunication_interface.dart';
import 'package:elize/app/modules/global/comunication-card/implementations/representative_comunication_adapter.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';

/// Widget reutilizable para mostrar comunicaciones usando la interface común.
///
/// Este widget demuestra cómo usar ComunicationInterface para crear un componente
/// que funciona tanto para representantes como para personal.
class UnifiedComunicationCard extends StatelessWidget {
  final ComunicationInterface comunication;
  final VoidCallback? onTap;
  final VoidCallback? onChatTap;
  final bool showTags;

  const UnifiedComunicationCard({
    super.key,
    required this.comunication,
    this.onTap,
    this.onChatTap,
    this.showTags = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 8),
              _buildContent(),
              if (showTags) ...[
                const SizedBox(height: 12),
                _buildTags(),
              ],
              const SizedBox(height: 12),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            comunication.asunto ?? 'Sin asunto',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (comunication.hayRespuesta)
          Icon(
            Icons.chat_bubble_outline,
            size: 20,
            color: Colors.blue[600],
          ),
      ],
    );
  }

  Widget _buildContent() {
    return Text(
      comunication.detalle ?? 'Sin contenido',
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey[700],
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildTags() {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        // Tag de tipo de comunicación
        if (comunication.tipoComunicacion != null)
          _buildTag(
            text: comunication.tipoComunicacion!,
            color: Colors.blue[100]!,
            textColor: Colors.blue[800]!,
          ),

        // Tag de prioridad
        if (comunication.prioridad != null) _buildPriorityTag(),

        // Tag de archivos
        if (comunication.hayArchivos)
          _buildTag(
            text: 'Archivos',
            color: Colors.orange[100]!,
            textColor: Colors.orange[800]!,
            icon: Icons.attach_file,
          ),

        // Tags específicos para representante
        ..._buildRepresentativeTags(),
      ],
    );
  }

  Widget _buildPriorityTag() {
    Color color;
    Color textColor;

    switch (comunication.prioridad?.toLowerCase()) {
      case 'urgente':
        color = Colors.red[100]!;
        textColor = Colors.red[800]!;
        break;
      case 'preocupante':
        color = Colors.orange[100]!;
        textColor = Colors.orange[800]!;
        break;
      default:
        color = Colors.grey[200]!;
        textColor = Colors.grey[700]!;
    }

    return _buildTag(
      text: comunication.prioridad!,
      color: color,
      textColor: textColor,
    );
  }

  List<Widget> _buildRepresentativeTags() {
    final tags = <Widget>[];

    // Si es un adaptador de representante, mostrar tags específicos
    if (comunication is RepresentativeComunicationAdapter) {
      final adapter = comunication as RepresentativeComunicationAdapter;

      // Tag de visto/no visto
      if (adapter.visto != null) {
        tags.add(_buildTag(
          text: adapter.visto! ? 'Leído' : 'No leído',
          color: adapter.visto! ? Colors.green[100]! : Colors.red[100]!,
          textColor: adapter.visto! ? Colors.green[800]! : Colors.red[800]!,
          icon: adapter.visto! ? Icons.visibility : Icons.visibility_off,
        ));
      }
    }

    return tags;
  }

  Widget _buildTag({
    required String text,
    required Color color,
    required Color textColor,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        // Fecha
        if (comunication.fechaCaducidad != null)
          Text(
            _formatDate(comunication.fechaCaducidad!),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),

        const Spacer(),

        // Botón de chat si hay respuestas disponibles
        if (comunication.hayRespuesta && onChatTap != null)
          TextButton.icon(
            onPressed: onChatTap,
            icon: const Icon(Icons.chat, size: 16),
            label: const Text('Chat'),
            style: TextButton.styleFrom(
              foregroundColor: Colors.blue[600],
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}

/// Factory para crear tarjetas desde diferentes tipos de comunicación
class ComunicationCardFactory {
  /// Crea una tarjeta para comunicaciones de representante
  static Widget forRepresentative({
    required Comunication comunication,
    VoidCallback? onTap,
    VoidCallback? onChatTap,
    bool showTags = true,
  }) {
    final adapter = RepresentativeComunicationAdapter(comunication);

    return UnifiedComunicationCard(
      comunication: adapter,
      onTap: onTap,
      onChatTap: onChatTap,
      showTags: showTags,
    );
  }

  /// Crea una tarjeta desde una interface común (para widgets genéricos)
  static Widget fromInterface({
    required ComunicationInterface comunication,
    VoidCallback? onTap,
    VoidCallback? onChatTap,
    bool showTags = true,
  }) {
    return UnifiedComunicationCard(
      comunication: comunication,
      onTap: onTap,
      onChatTap: onChatTap,
      showTags: showTags,
    );
  }
}

/*
EJEMPLO DE USO EN LA VISTA:

```dart
// En representative/comunications/views/comunications_view.dart

class ComunicationsView extends GetView<ComunicationsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => ListView.builder(
        itemCount: controller.comunications.length,
        itemBuilder: (context, index) {
          final comunication = controller.comunications[index];
          
          // Usar el factory para crear la tarjeta
          return ComunicationCardFactory.forRepresentative(
            comunication: comunication,
            onTap: () => controller.goToDetail(comunication),
            onChatTap: comunication.respuesta == true 
              ? () => controller.goToChat(comunication)
              : null,
          );
        },
      )),
    );
  }
}

// O usando el adaptador directamente:
final adapter = RepresentativeComunicationAdapter(comunication);
return UnifiedComunicationCard(
  comunication: adapter,
  onTap: () => controller.showDetail(adapter.originalModel),
  onChatTap: adapter.hayRespuesta ? () => controller.openChat(adapter.originalModel) : null,
);
```

VENTAJAS DE ESTA IMPLEMENTACIÓN:

✅ Widget 100% reutilizable entre representante y personal
✅ Usa la interface común para máxima compatibilidad
✅ Preserva acceso a funcionalidades específicas cuando es necesario
✅ Factory pattern para fácil creación desde diferentes contextos
✅ Tags inteligentes que se adaptan al tipo de comunicación
✅ Código limpio y mantenible
*/
