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
    if (controller.comunication.isEnviado) {
      return controller.comunication.nombreReceptor ?? "Comunicación";
    } else {
      return controller.comunication.emisor ?? "Comunicación";
    }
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
          child: Column(
            children: [
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: getNombreDelChat(controller),
                showChangeRepresentative: false,
                withPadding: false,
                color: Get.theme.colorScheme.surface,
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
                  isDisabled:
                      !(controller.comunication.enviarRespuesta ?? false),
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
