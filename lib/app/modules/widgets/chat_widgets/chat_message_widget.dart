import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/widgets/photo_widget.dart';
import 'package:flutter/material.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:get/get.dart';

/// Widget simplificado para mostrar mensajes de chat
/// 
/// Usa directamente los datos del modelo Respuesta sin lógica extra
/// de nombres anteriores o adivinanza de fotos
class ChatMessage extends StatelessWidget {
  final Respuesta r;
  // final bool isRespondable; // Deshabilitado - ya no se usa respuesta a mensajes
  final bool isMyMessage;
  final RxList<Respuesta>? subrespuestas;
  final AnimationController? animationController;
  // final RxInt? idSelected; // Deshabilitado - ya no se usa respuesta a mensajes
  // final FocusNode? fn; // Deshabilitado - ya no se usa respuesta a mensajes

  ChatMessage({
    super.key,
    required this.r,
    this.animationController,
    required this.isMyMessage,
    this.subrespuestas,
  });

  // Variable para offset de deslizamiento deshabilitada
  // final offset = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    // Verificar si es un separador de fecha o hora
    if (_isSeparator()) {
      return _buildSeparator();
    }

    // FIX: Simplificado - solo tres variantes básicas sin lógica extra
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
              color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.3),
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
                  ? Get.theme.colorScheme.primary. withValues(alpha: 0.1)
                  : Get.theme.colorScheme.onSurface. withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(isDateSeparator ? 12 : 8),
              border: isDateSeparator
                  ? Border.all(
                      color: Get.theme.colorScheme.primary. withValues(alpha: 0.3),
                      width: 1,
                    )
                  : null,
            ),
            child: Text(
              text,
              style: TextStyle(
                color: isDateSeparator
                    ? Get.theme.colorScheme.primary
                    : Get.theme.colorScheme.onSurface. withValues(alpha: 0.6),
                fontSize: isDateSeparator ? 13 : 11,
                fontWeight: isDateSeparator ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: Get.theme.colorScheme.onSurface. withValues(alpha: 0.3),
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

  //Widget respondable(Widget child) {
    // Funcionalidad de respuesta a mensajes deshabilitada
    // FIX: Simplificado - solo para personal, sin lógica extra
    // if (!GlobalMemory.to.isPersonal) {
    //   return child;
    // }

    // return GestureDetector(
    //   onHorizontalDragUpdate: (details) {
    //     offset.value += details.primaryDelta!;
    //     if (offset.value > MediaQuery.of(Get.context!).size.width / 5) {
    //       offset.value = MediaQuery.of(Get.context!).size.width / 5;
    //     }
    //     if (offset.value < 0) {
    //       offset.value = 0;
    //     }
    //   },
    //   onHorizontalDragEnd: (details) {
    //     if (offset.value == MediaQuery.of(Get.context!).size.width / 5) {
    //       idSelected!.value = r.id!;
    //       fn?.requestFocus();
    //     }
    //     offset.value = 0.0;
    //   },
    //   child: Obx(
    //     () => Transform.translate(
    //       offset: Offset(offset.value, 0),
    //       child: child,
    //     ),
    //   ),
    // );
    
    // Retornar el widget sin funcionalidad de respuesta
    //return child;
  //}

  /// FIX: Mensajes propios simplificados - solo datos del modelo
  Widget _myMessage() {

    String? miFoto = "";

    if(GlobalMemory.to.isPersonal){
      miFoto = dashboardController.modules.fotoPerfil?.path ?? "";
    }else{
      miFoto = dashboardController.representativeSelected?.rutaFoto ?? "";
    }
    
    return Container(
      margin: const EdgeInsets.only(
        bottom: 5,
        left: 50,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // FIX: Mostrar tiempo si está disponible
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
                    r.comentario ?? "Sin contenido",
                    style: TextStyle(
                        color: Get.theme.colorScheme.surface, fontSize: 14),
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),

          PhotoWidget(
            urlPhoto1: miFoto,
          ),
        ],
      ),
    );
  }

  /// FIX: Mensajes recibidos simplificados - solo datos del modelo
  Widget _notMyMessage() {
    return Container(
      margin: const EdgeInsets.only(right: 50, bottom: 5, top: 15),
      child: Row(
        children: [
          // FIX: Usar directamente la foto del modelo
          PhotoWidget(
            urlPhoto1: r.foto?.path, 
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Text(
                //  r.nombres ?? "Usuario",
                //  style: TextStyle(
                //      color: Get.theme.colorScheme.onSecondary,
                //      fontWeight: FontWeight.bold,
                //      fontSize: 12),
                //),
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
                      // Borde de selección deshabilitado
                      // border: idSelected?.value == r.id!
                      //     ? Border.all(width: 4, color: Colors.black)
                      //     : null
                      ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Mostrar tiempo si está disponible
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
                      Text(
                        r.comentario ?? "Sin contenido",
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

  /// FIX: Mensajes para personal simplificados
  Widget _notMyMessagePersonal() {
    var child = Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           _notMyMessage(),
          
          Obx(() => subrespuestas != null && subrespuestas!.isNotEmpty
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: subrespuestas!.map((e) {
                    return Container(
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
                        e.comentario ?? "Sin contenido",
                        style: TextStyle(
                            color: Get.theme.colorScheme.surface, fontSize: 14),
                        textAlign: TextAlign.start,
                      ),
                    );
                  }).toList())
              : const SizedBox.shrink())
        ],
      ),
    );

    // Funcionalidad de respuesta deshabilitada
    // return isRespondable ? respondable(child) : child;
    return child;
  }
}
