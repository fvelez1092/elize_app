import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/widgets/photo_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

final _logger = Logger();

class ChatMessage extends StatelessWidget {
  // final String uid;
  final Respuesta r;
  // final String text;
  // final String nombre;
  // final int idMessage;
  final bool isRespondable;
  final bool isMyMessage;
  final RxList<Respuesta>? subrespuestas;
  final AnimationController? animationController;
  final RxInt? idSelected;
  final FocusNode? fn;
  final String? namePrev;

  ChatMessage({
    super.key,
    // required this.text,
    required this.r,
    this.animationController,
    required this.isMyMessage,
    // required this.nombre,
    // required this.idMessage,
    this.idSelected,
    this.subrespuestas,
    required this.fn,
    this.namePrev,
    required this.isRespondable,
  });

  final offset = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    // Verificar si es un separador de fecha o hora
    if (_isSeparator()) {
      return _buildSeparator();
    }

    // final authService= Provider.of<AuthService>(context, listen: false);
    return isMyMessage
        ? _myMessage()
        : GlobalMemory.to.isPersonal
            ? _notMyMessagePersonal()
            : _notMyMessage();
  }

  /// Verifica si este mensaje es un separador de fecha o hora
  bool _isSeparator() {
    return r.nombres == "SEPARATOR_DATE" || r.nombres == "SEPARATOR_TIME";
  }

  /// Construye el widget separador
  Widget _buildSeparator() {
    final isDateSeparator = r.nombres == "SEPARATOR_DATE";
    final text = r.comentario ?? "";

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: Get.theme.colorScheme.onSurface.withOpacity(0.3),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            padding: EdgeInsets.symmetric(
              horizontal: isDateSeparator ? 12 : 8,
              vertical: isDateSeparator ? 6 : 4,
            ),
            decoration: BoxDecoration(
              color: isDateSeparator
                  ? Get.theme.colorScheme.primary.withOpacity(0.1)
                  : Get.theme.colorScheme.onSurface.withOpacity(0.05),
              borderRadius: BorderRadius.circular(isDateSeparator ? 12 : 8),
              border: isDateSeparator
                  ? Border.all(
                      color: Get.theme.colorScheme.primary.withOpacity(0.3),
                      width: 1,
                    )
                  : null,
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isDateSeparator
                    ? Get.theme.colorScheme.primary
                    : Get.theme.colorScheme.onSurface.withOpacity(0.6),
                fontSize: isDateSeparator ? 13 : 11,
                fontWeight: isDateSeparator ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: Get.theme.colorScheme.onSurface.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }

  Widget animated(Widget child) {
    if (animationController != null) {
      return FadeTransition(
          opacity: animationController!,
          child: SizeTransition(
              sizeFactor: CurvedAnimation(
                  parent: animationController!, curve: Curves.easeOut),
              child: child));
    } else {
      return child;
    }
  }

  Widget respondable(Widget child) {
    // ═══════════════════════════════════════════════════════════════════
    // LIMITACIÓN REPRESENTANTE: NO PERMITIR ARRASTRAR PARA RESPONDER
    // ═══════════════════════════════════════════════════════════════════
    // Los representantes no deben tener la funcionalidad de arrastrar para responder
    // Solo el personal/docentes pueden usar esta funcionalidad
    if (!GlobalMemory.to.isPersonal) {
      // Si es representante, retornar el widget sin funcionalidad de arrastre
      return child;
    }

    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        offset.value += details.primaryDelta!;
        if (offset.value > MediaQuery.of(Get.context!).size.width / 5) {
          offset.value = MediaQuery.of(Get.context!).size.width / 5;
        }
        if (offset.value < 0) {
          offset.value = 0;
        }
      },
      onHorizontalDragEnd: (details) {
        if (offset.value == MediaQuery.of(Get.context!).size.width / 5) {
          // ScaffoldMessenger.of(Get.context!).showSnackBar(
          //   SnackBar(content: Text('Respondido: ${text}')),
          // );
          idSelected!.value = r.id!;
          fn?.requestFocus();
        }
        offset.value = 0.0; // Reinicia el desplazamiento
      },
      child: Obx(
        () => Transform.translate(
          offset: Offset(offset.value, 0),
          child: child,
        ),
      ),
    );
  }

  Widget wrapObx({required Widget child}) {
    if (GlobalMemory.to.isPersonal) {
      return Obx(() => child);
    } else {
      return child;
    }
  }

  Widget _myMessage() {
    return Container(
      // width: 200,
      margin: const EdgeInsets.only(
        // right: 5,
        bottom: 5,
        left: 50,
      ),
      // color: Colors.red,
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // ✅ FIX: NO mostrar nombre para mensajes propios
                // Solo mostrar nombre si no es mi mensaje Y es diferente al anterior
                if (!isMyMessage &&
                    (namePrev == null ||
                        namePrev != (r.nombres ?? "desconocido")))
                  Text(
                    // antes: (namePrev == null || namePrev != (r.nombres ?? "desconocido"))

                    r.nombres ?? "desconocido",
                    style: TextStyle(
                        color: Get.theme.colorScheme.onSecondary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                // Etiqueta de tiempo ARRIBA del mensaje
                if (r.fechaCreacion != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      formatDateShort(date: r.fechaCreacion!),
                      style: TextStyle(
                          color: Get.theme.colorScheme.onSecondary,
                          fontWeight: FontWeight.w200,
                          fontSize: 12),
                    ),
                  ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.onPrimaryContainer,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Text(
                    r.comentario ?? "no hay texto",
                    style: TextStyle(
                        color: Get.theme.colorScheme.surface, fontSize: 14),
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 5,
          ),
          PhotoWidget(
            // FIX: Para mensajes propios, usar la foto del usuario actual
            // ANTES: urlPhoto1: r.foto?.path, (usaba la foto del remitente en lugar del usuario actual)
            // AHORA: Intentar usar la foto del usuario actual si está disponible, sino usar la del mensaje
            urlPhoto1: _getUserPhoto(),
          ),
        ],
      ),
    );
  }

  Widget _notMyMessage() {
    return Container(
      margin: const EdgeInsets.only(right: 50, bottom: 5, top: 15
          // left: 5,
          ),
      child: Row(
        children: [
          PhotoWidget(
            urlPhoto1: r.foto?.path,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  r.nombres ?? "desconocido",
                  style: TextStyle(
                      color: Get.theme.colorScheme.onSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                      color: Get.theme.colorScheme.onInverseSurface,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      border: idSelected?.value == r.id!
                          ? Border.all(width: 4, color: Colors.black)
                          : null),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Etiqueta de tiempo ARRIBA del mensaje
                      if (r.fechaCreacion != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            formatDateShort(date: r.fechaCreacion!),
                            style: TextStyle(
                                color: Get.theme.colorScheme.onSecondary,
                                fontWeight: FontWeight.w200,
                                fontSize: 12),
                          ),
                        ),
                      // Text(
                      //   r.nombres ?? "desconocido",
                      //   style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      //   textAlign: TextAlign.start,
                      // ),
                      Text(
                        r.comentario ?? "no hay texto",
                        style: TextStyle(
                            color: Get.theme.colorScheme.onPrimary,
                            fontSize: 14),
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _notMyMessagePersonal() {
    var child = Align(
      alignment: Alignment.centerLeft,
      child:
          // Obx(
          // () =>
          Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => _notMyMessage()),
          Obx(() => subrespuestas != null && subrespuestas!.isNotEmpty
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: subrespuestas!.map((e) {
                    return Container(
                      // alignment: Alignment.centerLeft,
                      // width: double.minPositive,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      margin: const EdgeInsets.only(
                        right: 50,
                        bottom: 5,
                        left: 50,
                      ),
                      decoration: const BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          )),
                      child: Text(
                        e.comentario ?? "",
                        style: TextStyle(
                            color: Get.theme.colorScheme.surface, fontSize: 14),
                        textAlign: TextAlign.start,
                      ),
                    );
                  }).toList())
              : const SizedBox.shrink())
        ],
      ),

      // ),
    );

    return isRespondable ? respondable(child) : child;
  }

  /// Obtiene la foto correcta para mostrar en el mensaje
  /// Para mensajes propios: intenta usar foto del usuario actual, sino usa la del mensaje
  /// Para mensajes de otros: usa la foto del remitente
  String? _getUserPhoto() {
    if (isMyMessage) {
      // Para mensajes propios, intentar obtener la foto del usuario actual
      try {
        // Usar Get.find para acceder al DashboardController de forma segura
        final dashController = Get.find<DashboardController>();
        if (dashController != null &&
            dashController.toString().contains('DashboardController')) {
          return dashController.modules?.fotoPerfil?.path;
        }
      } catch (e) {
        // Si no se puede acceder al dashboard controller, usar foto del mensaje
        _logger.e(
            '⚠️ No se pudo acceder a DashboardController para foto de usuario: $e');
      }

      // Fallback: usar la foto del mensaje si no se puede obtener la del usuario
      return r.foto?.path;
    } else {
      // Para mensajes de otros, usar la foto del remitente
      return r.foto?.path;
    }
  }
}
