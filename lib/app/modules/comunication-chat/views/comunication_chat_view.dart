import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/box_input_chat_widget.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/comunication_chat_controller.dart';

class ComunicationChatView extends StatefulWidget {
  const ComunicationChatView({super.key});

  @override
  State<ComunicationChatView> createState() => _ComunicationChatViewState();
}

class _ComunicationChatViewState extends State<ComunicationChatView> with TickerProviderStateMixin {
  @override
  void initState() {
    controller = Get.put(ComunicationChatController(tp: this));
    controller.getDetail(_loadHistory);
    super.initState();
  }

  void _loadHistory() async {
    // si estoy montado
    if (!mounted) return;
    final history = controller.comunication.respuestas!.map((m) => ChatMessage(
        fn: controller.fn,
        // idMessage: m.id!,
        // nombre: m.nombres ?? "desconocido",
        // text: m.comentario ?? "no se encontro el mensaje",
        r: m,
        isMyMessage: m.respuestaDocente == true ? false : true,
        animationController: AnimationController(vsync: this, duration: const Duration(milliseconds: 300))..forward()));
    // setState(() {
    // messagesWidget.insertAll(0, history);
    for (var element in history) {
      controller.messagesWidget.insert(0, element);
    }
    // });
  }

  late ComunicationChatController controller;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
          child: Column(
            children: [
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: "Comunicación",
                showChangeRepresentative: false,
                withPadding: false,
              ),
              Expanded(
                child: Obx(
                  () => controller.isLoading.value
                      ? const Center(child: CircularProgressIndicator())
                      : controller.messagesWidget.isNotEmpty
                          ? ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: controller.messagesWidget.length,
                              reverse: true,
                              itemBuilder: (_, i) => controller.messagesWidget[i],
                            )
                          : const SizedBox.shrink(),
                ),
              ),
              InputBoxChatWidget(
                  focusNode: controller.fn,
                  handleSubmitted: (value) async {
                    controller.fn.unfocus();
                    controller.messagesWidget.insert(
                        0,
                        ChatMessage(
                            fn: controller.fn,
                            // idMessage: 0,
                            // nombre: "Yo",
                            // text: value,
                            r: Respuesta(comentario: value, nombres: dashboardController.modules.nombresUsuario),
                            isMyMessage: true,
                            animationController:
                                AnimationController(vsync: this, duration: const Duration(milliseconds: 300))
                                  ..forward()));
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
