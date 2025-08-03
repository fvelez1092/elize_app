import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_box_input_widget.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_chat_controller.dart';

/// Extension para verificar si un String es null o vacío
extension StringExtensions on String? {
  bool get isNotNullOrEmpty => this != null && this!.isNotEmpty;
}

/// Vista principal del chat de comunicaciones personales.
///
/// Presenta una interfaz de chat con:
/// - AppBar con botón de refresh
/// - Lista de mensajes con scroll reverso (nuevos arriba)
/// - Indicador para responder a mensajes específicos
/// - Input box para escribir respuestas
/// - Estados de loading y empty
///
/// La vista es completamente reactiva y se actualiza automáticamente
/// cuando cambian los estados en el controller.
class PersonalComunicationChatView
    extends GetView<PersonalComunicationChatController> {
  const PersonalComunicationChatView({super.key});

  /// Determina si el usuario puede responder según las reglas del backend
  ///
  /// Reglas:
  /// 1. Si enviarRespuesta es true -> puede responder
  /// 2. Si enviarRespuesta es false -> NO puede responder
  /// 3. Si enviarRespuesta es null -> verificar fechaCaducidad:
  ///    - Si fechaCaducidad es null -> SIEMPRE puede responder (comunicaciones de representantes)
  ///    - Si fechaCaducidad existe -> comparar con fecha actual
  bool _canUserRespond(PersonalComunicationChatController controller) {
    final enviarRespuesta = controller.comunication.enviarRespuesta;
    final fechaCaducidad = controller.comunication.fechaCaducidad;

    // Regla 1: Backend dice explícitamente que SÍ puede responder
    if (enviarRespuesta == true) {
      return true;
    }

    // Regla 2: Backend dice explícitamente que NO puede responder
    if (enviarRespuesta == false) {
      return false;
    }

    // Regla 3: enviarRespuesta es null - verificar fechaCaducidad
    if (enviarRespuesta == null) {
      // Si no hay fecha de caducidad, la comunicación nunca expira (representantes)
      if (fechaCaducidad == null) {
        return true;
      }

      // Si hay fecha de caducidad, verificar si aún está vigente
      return fechaCaducidad.isAfter(DateTime.now());
    }

    // Fallback - no debería llegar aquí
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding:
              EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
          child: base(),
        ),
      ),
    );
  }

  /// Construye la estructura principal del chat
  /// Utiliza un Scaffold con Column que contiene AppBar, Lista de mensajes e Input
  Column base() {
    // controller.comunication.isEnviado?
    //               controller.comunication.receptor ?? "Comunicación"
    //               : controller.comunication.emisor.isNotNullOrEmpty
    //                   ? controller.comunication.emisor!
    //                   : controller.partnerName.value,

    String getNombreDelChat(PersonalComunicationChatController controller) {
      if (controller.comunication.isEnviado) {
        if (controller.partnerName.value.isNotNullOrEmpty) {
          return controller.partnerName.value;
        }
        return controller.comunication.receptor ?? "Comunicación";
      } else {
        return controller.comunication.emisor ?? "Comunicación";
      }
    }

    return Column(
      children: [
        MyAppBarWidget(
          withPadding: false,
          onPressedBack: () => Get.back(),
          text: getNombreDelChat(controller),
          showChangeRepresentative: false,
          color: Get.theme.colorScheme.surface,
          actions: [
            ItemSplashWidget(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(50),
              ),
              onTap: () {
                controller.loadChatMessages();
              },
              child: SizedBox(
                // padding: const EdgeInsets.all(7),
                width: Get.height < 750 ? 40 : 50,
                height: Get.height < 750 ? 40 : 50,

                child: Icon(
                  Icons.refresh_outlined,
                  size: Get.height < 750 ? 20 : 24,
                ),
              ),
            )
          ],
        ),
        // Área principal del chat con estados reactivos
        Expanded(
          child: Obx(() => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : controller.messagesWidget.isNotEmpty
                  ? ListView.builder(
                      controller: controller.scrollController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: controller.messagesWidget.length,
                      reverse: true, // Mensajes nuevos arriba
                      itemBuilder: (_, i) => controller.messagesWidget[i],
                    )
                  : const Center(
                      child: DontDataWidget(
                        svgDir: "assets/svgs/si-comunication.svg",
                        height: 175,
                        textTitle: "Aún no hay mensajes",
                        textSubtitle:
                            "Aún no tienes comunicaciones enviadas o por leer.",
                      ),
                    )),
        ),

        // // Indicadores de ayuda y respuesta seleccionada
        // Obx(() =>
        //     controller.idResponseSelected.value == -1 && !controller.isRecibida
        //         ? Container(
        //             padding: const EdgeInsets.symmetric(vertical: 7),
        //             child: Text(
        //               "Desliza el mensaje hacia la derecha para responder.",
        //               style: TextStyle(
        //                 fontWeight: FontWeight.w600,
        //                 fontSize: Get.height < 750 ? 11 : 12,
        //                 color: ColorsApp.titles2,
        //               ),
        //               textAlign: TextAlign.center,
        //             ),
        //           )
        //         : const SizedBox.shrink()),

        // // Indicador visual del mensaje seleccionado para responder
        // Obx(
        //   () => controller.idResponseSelected.value != -1
        //       ? Container(
        //           margin:
        //               const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        //           padding: const EdgeInsets.all(12),
        //           decoration: BoxDecoration(
        //             color: Colors.grey[200],
        //             borderRadius: BorderRadius.circular(8),
        //           ),
        //           child: Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //             children: [
        //               Expanded(
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     const Text(
        //                       'Respondiendo a:',
        //                       style: TextStyle(
        //                         fontWeight: FontWeight.bold,
        //                         color: Colors.black54,
        //                       ),
        //                     ),
        //                     Text(
        //                       controller.respuestas
        //                               .firstWhere((element) =>
        //                                   element.id ==
        //                                   controller.idResponseSelected.value)
        //                               .nombres ??
        //                           "desconocido",
        //                       style: const TextStyle(color: Colors.black87),
        //                       overflow: TextOverflow.ellipsis,
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               IconButton(
        //                 icon: const Icon(Icons.close, color: Colors.red),
        //                 onPressed: () {
        //                   controller.idResponseSelected.value = -1;
        //                   controller.fc.unfocus();
        //                 },
        //               ),
        //             ],
        //           ),
        //         )
        //       : const SizedBox.shrink(),
        // ),

        // Área de input o indicador de conversación finalizada
        Obx(
          () => EnableWidget(
            absorber: controller.isSending.value,
            child: InputBoxChatWidget(
                isDisabled: !_canUserRespond(controller),
                disabledPlaceholder: "Esta conversación ya expiró.",
                focusNode: controller.fc,
                onHeightChanged: controller.handleInputHeightChanged,
                handleSubmitted: (value) async {
                  // aniadir la respuesta a la lista de respuestas
                  controller.respuestas.add(
                    Respuesta(
                      comentario: value,
                    ),
                  );
                  controller.messagesWidget.insert(
                    0,
                    ChatMessage(
                      r: Respuesta(
                        comentario: value,
                      ),
                      isMyMessage: true,
                      subrespuestas: <Respuesta>[].obs,
                    ),
                  );
                  // Auto-scroll después de insertar mensaje
                  controller.scrollToTop();

                  controller.fc.unfocus();
                  var respuesta = controller.messagesWidget.firstWhereOrNull(
                      (element) =>
                          element.r.id == controller.idResponseSelected.value);

                  respuesta?.subrespuestas!.add(
                    Respuesta(
                      comentario: value,
                    ),
                  );

                  var valid = await controller.sendComunication(value);

                  if (!valid[0]) {
                    // remover el mensaje de la subrespuesta
                    var respuesta = controller.messagesWidget.firstWhereOrNull(
                        (element) => element.r.id == valid[1]);
                    // remover la ultima subrespuesta
                    respuesta?.subrespuestas!.removeLast();
                  }
                }),
          ),
        ),
        const SizedBox(
          height: 10,
        )
        // : const SizedBox.shrink()
      ],
    );
  }
}
