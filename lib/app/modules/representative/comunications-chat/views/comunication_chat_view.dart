import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_box_input_widget.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_message_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/comunication_chat_controller.dart';

class ComunicationChatView extends GetView<ComunicationChatController> {
  const ComunicationChatView({super.key});

  String getNombreDelChat(ComunicationChatController controller) {
    String? nombreChat = controller.comunication.nombreChatPartner;
    if (nombreChat != null && nombreChat != "") {
      // Si está el nombre, mostrarlo
      return nombreChat;
    }

    // Si no está el nombreChatPartner
    if (controller.comunication.isEnviado) {
      return controller.comunication.nombreReceptor ?? "Comunicación";
    } else {
      return controller.comunication.emisor ?? "Comunicación";
    }
  }

  /// Determina si el usuario puede responder según las reglas del backend
  ///
  /// Reglas:
  /// 1. Si enviarRespuesta es true -> puede responder
  /// 2. Si enviarRespuesta es false -> NO puede responder
  /// 3. Si enviarRespuesta es null -> verificar fechaCaducidad:
  ///    - Si fechaCaducidad es null -> SIEMPRE puede responder (comunicaciones de representantes)
  ///    - Si fechaCaducidad existe -> comparar con fecha actual
  bool _canUserRespond(ComunicationChatController controller) {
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
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        body: Padding(
          padding:
              EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
          child: Column(
            children: [
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: getNombreDelChat(controller),
                showChangeRepresentative: false,
                withPadding: false,
                actions: [
                  ItemSplashWidget(
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onTap: () {
                      controller.getDetail();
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
              Expanded(
                child: Obx(
                  () => controller.isLoading.value
                      ? const Center(child: CircularProgressIndicator())
                      : controller.messagesWidget.isNotEmpty
                          ? ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              controller: controller.scrollController,
                              itemCount: controller.messagesWidget.length,
                              reverse: true,
                              itemBuilder: (_, i) =>
                                  controller.messagesWidget[i],
                            )
                          : const Center(
                              child: DontDataWidget(
                                svgDir: "assets/svgs/si-comunication.svg",
                                height: 175,
                                // width: 20,

                                textTitle: "Aún no hay mensajes",
                                textSubtitle:
                                    "Aún no tienes comunicaciones enviadas o por leer.",
                              ),
                            ),
                ),
              ),
              InputBoxChatWidget(
                  focusNode: controller.fn,
                  isDisabled: !_canUserRespond(controller),
                  disabledPlaceholder: "Esta conversación ya expiró.",
                  onHeightChanged: controller.handleInputHeightChanged,
                  handleSubmitted: (value) async {
                    // controller.fn.unfocus();
                    controller.messagesWidget.insert(
                        0,
                        ChatMessage(
                          r: Respuesta(
                              comentario: value,
                              nombres:
                                  dashboardController.modules.nombresUsuario),
                          isMyMessage: true,
                        ));
                    var valid = await controller.sendComunication(value);
                    if (!valid) {
                      controller.messagesWidget.removeAt(0);
                      // messagesWidget.refresh();
                    }
                  }),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ),
      ),
    );
  }
}
