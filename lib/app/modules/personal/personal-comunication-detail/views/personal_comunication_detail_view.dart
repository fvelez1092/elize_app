import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/container_detail_comunication_widget.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/box_input_chat_widget.dart';
import 'package:elize/app/modules/representative/comunications-detail/widgets/chat_message_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_detail_controller.dart';

class PersonalComunicationDetailView extends StatefulWidget {
  const PersonalComunicationDetailView({super.key});

  @override
  State<PersonalComunicationDetailView> createState() =>
      _PersonalComunicationDetailViewState();
}

class _PersonalComunicationDetailViewState
    extends State<PersonalComunicationDetailView>
    with TickerProviderStateMixin {
  final messagesWidget = <ChatMessage>[].obs;
  late PersonalComunicationDetailController controller;

  @override
  void initState() {
    controller = Get.put<PersonalComunicationDetailController>(PersonalComunicationDetailController(pp: Get.find(), tp: this));
    controller.getDetail(_loadHistory);
    super.initState();
  }

  void _loadHistory() async {
    final history = controller.comunication.respuestas!.map((m) => ChatMessage(
        subrespuestas: m.subRespuestas,
        idMessage: m.id!,
        idSelected: controller.idResponseSelected,
        nombre: m.nombres ?? "desconocido",
        isMyMessage: m.respuestaDocente == true ? true : false,
        text: m.comentario ?? "no se encontro el mensaje",
        animationController: AnimationController(
            vsync: this, duration: const Duration(milliseconds: 300))
          ..forward()));
    // setState(() {
    // messagesWidget.insertAll(0, history);
    for (var element in history) {
      messagesWidget.insert(0, element);
    }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(children: [
          MyAppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Comunicación detalle",
            showChangeRepresentative: false,
          ),

          // const SizedBox(height: 10),
          !(controller.comunication.respuesta ?? false)
              ? Flexible(child: containerMain())
              : Container(
                  margin: EdgeInsets.all(10),
                  child: ExpansionTile(
                      title: Text('tipo: ${controller.comunication.tipoComunicacion} asunto : ${controller.comunication.asunto!}'),
                      children: [
                        ContainerDetailComunicationWidget(
                            loading: controller.isLoading)
                      ]),
                ),
          Obx(
            () => !controller.isLoading.value && messagesWidget.isNotEmpty
                ? Flexible(
                    // flex: controller.responses.isNotEmpty ? 1 : 0,
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: messagesWidget.length,
                      reverse: true,
                      itemBuilder: (_, i) => messagesWidget[i],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          //   // Obx(() =>
          //   //     !controller.isLoading.value && controller.comunication.respuesta
          //   //         ? const Divider(height: 1, color: Colors.black)
          //   //         : const SizedBox.shrink()),
          Obx(() => controller.idResponseSelected.value != -1
              ? Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: EdgeInsets.all(12),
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
                              controller.comunication.respuestas!
                                      .firstWhere((element) =>
                                          element.id ==
                                          controller.idResponseSelected.value)
                                      .nombres ??
                                  "desconocido",
                              style: TextStyle(color: Colors.black87),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: Colors.red),
                        onPressed: () {
                          controller.idResponseSelected.value = -1;
                        },
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink()),
          Obx(() => !controller.isLoading.value &&
                  (controller.comunication.respuesta ?? false)
              ? InputBoxChatWidget(handleSubmitted: (value) async {
                  messagesWidget.insert(
                      0,
                      ChatMessage(
                          idSelected: controller.idResponseSelected,
                          idMessage: 0,
                          nombre: dashboardController.modules.nombresUsuario,
                          isMyMessage: true,
                          text: value,
                          animationController: AnimationController(
                              vsync: this,
                              duration: const Duration(milliseconds: 300))
                            ..forward()));
                  var valid = await controller.sendComunication(value);
                  if (!valid) {
                    messagesWidget.removeAt(0);
                  }
                })
              : const SizedBox.shrink())
        ]),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerDetailComunicationWidget(loading: controller.isLoading),
    ]);
  }
}
