import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/personal_create_comunication_controller.dart';

class PersonalCreateComunicationView extends GetView<PersonalCreateComunicationController> {
  const PersonalCreateComunicationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          children: [
            // simulate safeArea

            MyAppBarWidget(
              text: 'Registrar comunicación',
              onPressedBack: Get.back,
              actions: [
                InkWell(
                  onTap: () async {
                    if (controller.isLoading.value) return;
                    var response = await confirmAlert(text: "¿Está seguro de registrar la comunicación?");
                    if (response == true) {
                      controller.createComunication();
                    }
                  },
                  child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(Icons.save_outlined)),
                ),
                // ),
                // menu de opciones
                PopupMenuButton(
                  icon: const Icon(Icons.more_vert),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                        value: 1,
                        child: const Row(
                          children: [
                            Icon(Icons.timer_outlined),
                            SizedBox(width: 10),
                            Text("Programar comunicación"),
                          ],
                        ),
                        onTap: () async => {
                              await 0.3.delay(),
                              // si tengo un foco de teclado cerrarlo
                              // si el widget esta montado
                              // ignore: use_build_context_synchronously
                              if (FocusScope.of(context).hasFocus) FocusScope.of(context).unfocus(),
                              // Get.back(),
                              // showModal("title", "message"),
                              showSelectDateTime(
                                  text: "Programar comunicación",
                                  fecha: controller.dateProgramatedSelected,
                                  callback: (DateTime? date, TimeOfDay? time) => {
                                        controller.isProgramated.value = false,
                                        controller.isProgramated.value = true,

                                        controller.dateProgramatedSelected = date,
                                        controller.timeProgramatedSelected = time,
                                        controller.isProgramated.value = date != null && time != null,
                                        controller.isDraft.value =
                                            controller.isProgramated.value ? false : controller.isDraft.value,
                                        // controller.fechaActivitie.text = "${date.day}/${date.month}/${date.year} ${time.format(Get.context!)}"
                                      },
                                  time: controller.timeProgramatedSelected),
                            }),
                    PopupMenuItem(
                        value: 1,
                        child: const Row(
                          children: [
                            Icon(Icons.folder_outlined),
                            SizedBox(width: 10),
                            Text("Guardar en borrador"),
                          ],
                        ),
                        onTap: () async {
                          // si esta programada mostrar alerta de que no se programara y solo se pondra en borrador
                          if (controller.isProgramated.value) {
                            var response = await confirmAlert(
                                text:
                                    "No se puede programar una comunicación y guardarla en borrador, ¿Desea continuar?");
                            if (response ?? false) {
                              controller.isDraft.value = true;
                              controller.isProgramated.value = false;
                              controller.dateProgramatedSelected = null;
                              controller.timeProgramatedSelected = null;
                            }
                          } else {
                            controller.isDraft.value = true;
                          }
                        })
                  ],
                ),
              ],
            ),
            Obx(
              () => controller.isProgramated.value
                  ? Container(
                      width: Get.width,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      margin: EdgeInsets.only(
                        left: GlobalMemory.to.padding.left,
                        right: GlobalMemory.to.padding.left,
                        // top: GlobalMemory.to.padding.left,
                      ),
                      decoration: BoxDecoration(
                        // color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5),

                        // elevacion
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              "La comunicación será programada para el ${mapDays[controller.dateProgramatedSelected!.weekday]!.toLowerCase()} ${controller.dateProgramatedSelected!.day} de ${mapMonths[controller.dateProgramatedSelected!.month]} del ${controller.dateProgramatedSelected!.year} a las ${DateFormat("HH:mm").format(DateTime(controller.dateProgramatedSelected!.year, controller.dateProgramatedSelected!.month, controller.dateProgramatedSelected!.day, controller.timeProgramatedSelected!.hour, controller.timeProgramatedSelected!.minute))}",
                              style: TextStyle(
                                color: ColorsApp.black,
                                fontWeight: FontWeight.normal,
                                fontSize: Get.height < 750 ? 11 : 12,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                          const SizedBox(width: 10),
                          // icon to delete
                          ItemSplashWidget(
                            decoration: BoxDecoration(
                              color: ColorsApp.white,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            onTap: () {
                              controller.isProgramated.value = false;
                              controller.dateProgramatedSelected = null;
                              controller.timeProgramatedSelected = null;
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.close,
                                color: ColorsApp.black,
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            // lo mismo que el anterior pero con el borrador solo que diga esta comunicacion se guardara en borrador
            Obx(
              () => controller.isDraft.value
                  ? Container(
                      width: Get.width,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      margin: EdgeInsets.only(
                        left: GlobalMemory.to.padding.left,
                        right: GlobalMemory.to.padding.left,
                        // top: GlobalMemory.to.padding.left,
                      ),
                      decoration: BoxDecoration(
                        // color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5),

                        // elevacion
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              "Esta comunicación se guardará en borrador",
                              style: TextStyle(
                                color: ColorsApp.black,
                                fontWeight: FontWeight.normal,
                                fontSize: Get.height < 750 ? 11 : 12,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                          const SizedBox(width: 10),
                          // icon to delete
                          ItemSplashWidget(
                            decoration: BoxDecoration(
                              color: ColorsApp.white,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            onTap: () {
                              controller.isDraft.value = false;
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.close,
                                color: ColorsApp.black,
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            // si tengo algunas de las dos poner un sizedbox
            Obx(() => SizedBox(height: controller.isProgramated.value || controller.isDraft.value ? 10 : 0)),
            // Obx(
            //   () => controller.isDraft.value || controller.isProgramated.value
            //       ? const SizedBox(height: 10)
            //       : const SizedBox.shrink(),
            // ),
            Expanded(
                child: BodyWidget(
                    margin: GlobalMemory.to.padding,
                    isContainer: true,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left),
                    child: MyDropDownFilledWidget(
                      selected: controller.typeComSelected,
                      list: controller.curseParalelo,
                      haveMargin: true,
                      // color: Get.theme.colorScheme.surface,
                    ),
                  ),
                ]))
          ],
        ),
      ),
    );
  }
}
