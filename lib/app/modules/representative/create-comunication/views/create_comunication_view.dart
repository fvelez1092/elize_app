import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/add_files_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../controllers/create_comunication_controller.dart';

class CreateComunicationView extends GetView<CreateComunicationController> {
  const CreateComunicationView({super.key});
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.inverseSurface,
        body: SafeArea(
          child: Column(
            children: [
              // simulate safeArea

              MyAppBarWidget(
                text: 'Registrar comunicación',
                onPressedBack: Get.back,
                actions: [
                  InkWell(
                    onTap: () async {
                      // if (controller.isLoading.value) return;
                      // var response = await confirmAlert(text: "¿Está seguro de registrar la comunicación?");
                      // if (response == true) {
                      controller.createComunication();
                      // }
                    },
                    child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Get.theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: const Icon(Icons.save_outlined)),
                  ),
                ],
              ),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(15)),
                  margin: GlobalMemory.to.padding,
                  padding: EdgeInsets.symmetric(
                      horizontal: GlobalMemory.to.padding.left,
                      vertical: GlobalMemory.to.padding.left),
                  child: SingleChildScrollView(
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                          // isContainer: true,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // MyDropDownFilledWidget(
                            //   selected: controller.typeComSelected,
                            //   list: controller.typeComs,
                            //   haveMargin: false,
                            //   // color: Get.theme.colorScheme.surface,
                            // ),
                            // SizedBox(
                            //   height: GlobalMemory.to.padding.left / 2,
                            // ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(() => Text(
                                      "${controller.recepts.where((element) => element.selected.value == true).length} personal seleccionado",
                                      style: TextStyle(
                                          color:
                                              Get.theme.colorScheme.onPrimary,
                                          fontSize: Get.height < 700
                                              ? 12
                                              : Get.height < 750
                                                  ? 13
                                                  : 14),
                                    )),
                                TextButton(
                                  style: ButtonStyle(
                                      foregroundColor: WidgetStateProperty.all(
                                          Get.theme.colorScheme
                                              .onPrimaryContainer)),
                                  child: Obx(
                                      () => controller.isLoadingReceptors.value
                                          ? const CircularProgressIndicator()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Agregar",
                                                  style: TextStyle(
                                                      fontSize: Get.height < 700
                                                          ? 12
                                                          : Get.height < 750
                                                              ? 13
                                                              : 14),
                                                ),
                                                const Icon(
                                                  Icons.add_outlined,
                                                  // size: 20,
                                                )
                                              ],
                                            )),
                                  onPressed: () => controller.getReceptors(),
                                )
                              ],
                            ),
                            SizedBox(
                              height: GlobalMemory.to.padding.left / 2,
                            ),
                            // MyDropDownFilledWidget(
                            //   selected: controller.priorityComSelected,
                            //   list: controller.priorities,
                            //   haveMargin: false,
                            //   firstValidator: false,

                            //   // color: Get.theme.colorScheme.surface,
                            // ),
                            // SizedBox(
                            //   height: GlobalMemory.to.padding.left,
                            // ),
                            // Row(
                            //   children: [
                            //     Obx(
                            //       () => Checkbox(
                            //         value: controller.isResponse.value,
                            //         onChanged: (value) {
                            //           controller.isResponse.value = value!;
                            //         },
                            //       ),
                            //     ),
                            //     Text(
                            //       "Permitir respuestas",
                            //       style: TextStyle(
                            //           color: Get.theme.colorScheme.onPrimary,
                            //           fontSize: Get.height < 700
                            //               ? 12
                            //               : Get.height < 750
                            //                   ? 13
                            //                   : 14),
                            //     )
                            //   ],
                            // ),
                            // SizedBox(
                            //   height: GlobalMemory.to.padding.left,
                            // ),
                            // Obx(() => controller.isResponse.value
                            //     ? ItemSplashWidget(
                            //         onTap: () => showSelectDateTime(
                            //           text: "Fecha limite que pueden responder",
                            //           showSubtitle: false,
                            //           fecha: controller.dateEndResponse,
                            //           callback: (DateTime? date, TimeOfDay? time) => {
                            //             controller.dateEndResponse = date,
                            //             controller.timeEndRespone = time,
                            //             if (date != null)
                            //               controller.fechaActivitie.value =
                            //                   "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm:ss").format(DateTime(date.year, date.month, date.day, time?.hour ?? date.hour, time?.minute ?? date.minute))}"
                            //             else
                            //               controller.fechaActivitie.value = ""
                            //           },
                            //           time: controller.timeEndRespone,
                            //         ),
                            //         decoration: BoxDecoration(
                            //           color: Get.theme.colorScheme.primary.withOpacity(0.07),
                            //           borderRadius: BorderRadius.circular(5),

                            //           // elevacion
                            //         ),
                            //         child: Container(
                            //           width: Get.width,
                            //           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                            //           child: Text(
                            //             controller.fechaActivitie.value.isEmpty
                            //                 ? "Seleccionar fecha limite que pueden responder"
                            //                 : controller.fechaActivitie.value,
                            //             style: TextStyle(
                            //               color: Get.theme.colorScheme.onPrimary,
                            //               fontWeight: FontWeight.normal,
                            //               fontSize: Get.height < 750 ? 12 : 14,
                            //             ),
                            //           ),
                            //         ),
                            //       )
                            //     : SizedBox.shrink()),
                            // SizedBox(
                            //   height: GlobalMemory.to.padding.left,
                            // ),
                            InputWidget(
                              hintText: "Escribe el asunto de la comunicación",
                              controller: controller.asuntoController,
                              next: false,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Este campo es obligatorio";
                                }
                                return null;
                              },
                            ),
                            SizedBox(
                              height: GlobalMemory.to.padding.left,
                            ),
                            // InputWidget(
                            //   hintText:
                            //       "Escribe el contenido de la comunicación",
                            //   controller: controller.detalleController,
                            //   next: false,
                            //   maxLines: 5,
                            //   // newLine: true,
                            //   // validator: (value) {
                            //   //   if (value!.isEmpty) return "Este campo es obligatorio";
                            //   //   return null;
                            //   // },
                            // ),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: ItemSplashWidget(
                                decoration: BoxDecoration(
                                  color: Get.theme.colorScheme.primary
                                      .withOpacity(0.07),
                                  borderRadius: BorderRadius.circular(5),
                                  // elevacion
                                ),
                                onTap: () async {
                                  var resp = await Get.toNamed(
                                      Routes.htmlEditor,
                                      arguments:
                                          controller.descripcionResource.value);
                                  controller.descripcionResource.value = resp;
                                },
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Get.theme.colorScheme.primary
                                        .withOpacity(0.07),
                                    borderRadius: BorderRadius.circular(5),
                                    // elevacion
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 15),
                                  child: Obx(() => HtmlWidget(
                                        controller.descripcionResource.value
                                                .isEmpty
                                            ? "Agrega las directrices para realizar la actividad"
                                            : controller
                                                .descripcionResource.value,
                                        textStyle: controller
                                                .descripcionResource
                                                .value
                                                .isEmpty
                                            ? TextStyle(
                                                color: Get
                                                    .theme.colorScheme.onPrimary
                                                    .withOpacity(0.8),
                                                fontWeight: FontWeight.normal,
                                                fontSize:
                                                    Get.height < 750 ? 11 : 12,
                                              )
                                            : null,
                                      )),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: GlobalMemory.to.padding.left,
                            ),
                            AddFilesWidget(
                              pickFilesAction: controller.pickFilesAction,
                              files: controller.files,
                              // filesOld: controller.filesOldView,
                              removeFile: controller.removeFile,
                              // removeFilesOld: controller.remofeFileOld,
                              showTotalWeight: true,
                              text: "Agregar archivos (opcional)",
                              onlyOne: false,
                            ),
                          ]),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
