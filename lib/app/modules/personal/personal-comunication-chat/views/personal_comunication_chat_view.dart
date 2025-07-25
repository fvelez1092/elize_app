import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/box_input_chat_widget.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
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
    return Column(
      children: [
        MyAppBarWidget(
          withPadding: false,
          onPressedBack: () => Get.back(),
          text: controller.partnerName.value.isNotNullOrEmpty
              ? controller.partnerName.value
              : controller.comunication.isEnviado == true
                  ? controller.comunication.nombreReceptor ?? "Comunicación"
                  : controller.comunication.emisor.isNotNullOrEmpty
                      ? controller.comunication.emisor!
                      : "Comunicación",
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

        // Indicadores de ayuda y respuesta seleccionada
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
// 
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
        !(controller.comunication.enviarRespuesta ?? true)
            ? ContainerTag(
                borderRadius: BorderRadius.circular(15),
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                color: Get.theme.colorScheme.onInverseSurface,
                child: const Text(
                  "Esta conversación ha finalizado, por lo tanto ya no podrás enviar respuestas.",
                  style: TextStyle(
                      color: ColorsApp.success, fontStyle: FontStyle.italic),
                ),
              )
            : Obx(
                () => EnableWidget(
                  // Deshabilita input cuando no hay mensaje seleccionado (para comunicaciones enviadas)
                  // o cuando se está enviando un mensaje
                  absorber: controller.isSending.value,
                  child: InputBoxChatWidget(
                      focusNode: controller.fc,
                      handleSubmitted: (value) async {
                        // messagesWidget.insert(
                        //     0,
                        //     ChatMessage(
                        //         idSelected: controller.idResponseSelected,
                        //         idMessage: 0,
                        //         nombre: dashboardController.modules.nombresUsuario,
                        //         isMyMessage: true,
                        //         text: value,
                        //         animationController: AnimationController(
                        //             vsync: this,
                        //             duration: const Duration(milliseconds: 300))
                        //           ..forward()));

                        // aniadir la respuesta a la lista de respuestas
                        controller.respuestas.add(
                          Respuesta(
                            comentario: value,
                          ),
                        );
                        controller.messagesWidget.insert(
                          0,
                          ChatMessage(
                            isRespondable: false,
                            subrespuestas: <Respuesta>[].obs,
                            fn: controller.fc,
                            idSelected: controller.idResponseSelected,
                            r: Respuesta(
                              comentario: value,
                            ),
                            isMyMessage: true,
                          ),
                        );
                        // Auto-scroll después de insertar mensaje
                        controller.scrollToTop();

                        controller.fc.unfocus();
                        var respuesta = controller.messagesWidget
                            .firstWhereOrNull((element) =>
                                element.r.id ==
                                controller.idResponseSelected.value);

                        respuesta?.subrespuestas!.add(
                          Respuesta(
                            comentario: value,
                          ),
                        );

                        var valid = await controller.sendComunication(value);

                        if (!valid[0]) {
                          // remover el mensaje de la subrespuesta
                          var respuesta = controller.messagesWidget
                              .firstWhereOrNull(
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
