import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication_respuestas_response_model.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/box_input_chat_widget.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_chat_controller.dart';

class PersonalComunicationChatView extends StatefulWidget{
  const PersonalComunicationChatView({super.key});

  @override
  State<PersonalComunicationChatView> createState() =>
      _PersonalComunicationChatViewState();
}

class _PersonalComunicationChatViewState
    extends State<PersonalComunicationChatView> with TickerProviderStateMixin {
  late PersonalComunicationChatController controller;

  @override
  void initState() {
    // controller = Get.put<PersonalComunicationChatController>(PersonalComunicationChatController(pcp: Get.find()));
    controller = Get.find();
    controller.setearTikker(this);
    controller.getDetail(callback: _loadHistory);
    super.initState();
  }

  void _loadHistory() async {
    if (!mounted) return;
    final history = controller.respuestas.map((m) => ChatMessage(
        // etc: controller.controllerExpantioTile,
        fn: controller.fc,
        subrespuestas: m.subRespuestas!.obs,
        r: m,
        // idMessage: m.id!,
        // nombre: m.nombres ?? "desconocido",
        // text: m.comentario ?? "no se encontro el mensaje",
        idSelected: controller.idResponseSelected,
        isMyMessage: m.respuestaDocente == true ? true : false,
        animationController: AnimationController(
            vsync: this, duration: const Duration(milliseconds: 300))
          ..forward()));
    // setState(() {
    // messagesWidget.insertAll(0, history);
    for (var element in history) {
      controller.messagesWidget.insert(0, element);
    }
    // });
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
                withPadding: false,
                onPressedBack: () => Get.back(),
                text: "Chat de la comunicación",
                showChangeRepresentative: false,
                color: Get.theme.colorScheme.surface,
                actions: [
                  ItemSplashWidget(
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onTap: () {
                      controller.getDetail(callback: _loadHistory);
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
                              itemCount: controller.messagesWidget.length,
                              reverse: true,
                              itemBuilder: (_, i) =>
                                  controller.messagesWidget[i],
                            )
                          : const SizedBox.shrink(),
                ),
              ),

              //   // Obx(() =>
              //   //     !controller.isLoading.value && controller.comunication.respuesta
              //   //         ? const Divider(height: 1, color: Colors.black)
              //   //         : const SizedBox.shrink()),
              Obx(() => controller.idResponseSelected.value != -1
                  ? Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Respondiendo a:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  controller.respuestas
                                          .firstWhere((element) =>
                                              element.id ==
                                              controller
                                                  .idResponseSelected.value)
                                          .nombres ??
                                      "desconocido",
                                  style: const TextStyle(color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.red),
                            onPressed: () {
                              controller.idResponseSelected.value = -1;
                              controller.fc.unfocus();
                            },
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()),

              // (controller.comunication.respuesta ?? false)
              // ?
              Obx(
                () => EnableWidget(
                  absorber: controller.idResponseSelected.value == -1,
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
          ),
        ),
      ),
    );
  }
}
