import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/add_files_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/personal_create_comunication_controller.dart';

class PersonalCreateComunicationView
    extends GetView<PersonalCreateComunicationController> {
  const PersonalCreateComunicationView({super.key});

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
                      if (controller.isLoading.value) return;
                      var response = await confirmAlert(
                          text: "¿Está seguro de registrar la comunicación?");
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
                  // PopupMenuButton(
                  //   icon: const Icon(Icons.more_vert),
                  //   itemBuilder: (context) => [
                  //     PopupMenuItem(
                  //         value: 1,
                  //         child: const Row(
                  //           children: [
                  //             Icon(Icons.timer_outlined),
                  //             SizedBox(width: 10),
                  //             Text("Programar comunicación"),
                  //           ],
                  //         ),
                  //         onTap: () async => {
                  //               await 0.3.delay(),
                  //               // si tengo un foco de teclado cerrarlo
                  //               // si el widget esta montado
                  //               // ignore: use_build_context_synchronously
                  //               if (FocusScope.of(context).hasFocus) FocusScope.of(context).unfocus(),
                  //               // Get.back(),
                  //               // showModal("title", "message"),
                  //               showSelectDateTime(
                  //                   text: "Programar comunicación",
                  //                   fecha: controller.dateProgramatedSelected,
                  //                   callback: (DateTime? date, TimeOfDay? time) => {
                  //                         controller.isProgramated.value = false,
                  //                         controller.isProgramated.value = true,

                  //                         controller.dateProgramatedSelected = date,
                  //                         controller.timeProgramatedSelected = time,
                  //                         controller.isProgramated.value = date != null && time != null,
                  //                         controller.isDraft.value =
                  //                             controller.isProgramated.value ? false : controller.isDraft.value,
                  //                         // controller.fechaActivitie.text = "${date.day}/${date.month}/${date.year} ${time.format(Get.context!)}"
                  //                       },
                  //                   time: controller.timeProgramatedSelected),
                  //             }),
                  //     PopupMenuItem(
                  //         value: 1,
                  //         child: const Row(
                  //           children: [
                  //             Icon(Icons.folder_outlined),
                  //             SizedBox(width: 10),
                  //             Text("Guardar en borrador"),
                  //           ],
                  //         ),
                  //         onTap: () async {
                  //           // si esta programada mostrar alerta de que no se programara y solo se pondra en borrador
                  //           if (controller.isProgramated.value) {
                  //             var response = await confirmAlert(
                  //                 text:
                  //                     "No se puede programar una comunicación y guardarla en borrador, ¿Desea continuar?");
                  //             if (response ?? false) {
                  //               controller.isDraft.value = true;
                  //               controller.isProgramated.value = false;
                  //               controller.dateProgramatedSelected = null;
                  //               controller.timeProgramatedSelected = null;
                  //             }
                  //           } else {
                  //             controller.isDraft.value = true;
                  //           }
                  //         })
                  //   ],
                  // ),
                ],
              ),
              // Obx(
              //   () => controller.isProgramated.value
              //       ? Container(
              //           width: Get.width,
              //           padding: const EdgeInsets.symmetric(
              //             horizontal: 15,
              //           ),
              //           margin: EdgeInsets.only(
              //             left: GlobalMemory.to.padding.left,
              //             right: GlobalMemory.to.padding.left,
              //             // top: GlobalMemory.to.padding.left,
              //           ),
              //           decoration: BoxDecoration(
              //             // color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.1),
              //             borderRadius: BorderRadius.circular(5),

              //             // elevacion
              //           ),
              //           child: Row(
              //             crossAxisAlignment: CrossAxisAlignment.center,
              //             children: [
              //               Expanded(
              //                 child: Text(
              //                   "La comunicación será programada para el ${mapDays[controller.dateProgramatedSelected!.weekday]!.toLowerCase()} ${controller.dateProgramatedSelected!.day} de ${mapMonths[controller.dateProgramatedSelected!.month]} del ${controller.dateProgramatedSelected!.year} a las ${DateFormat("HH:mm").format(DateTime(controller.dateProgramatedSelected!.year, controller.dateProgramatedSelected!.month, controller.dateProgramatedSelected!.day, controller.timeProgramatedSelected!.hour, controller.timeProgramatedSelected!.minute))}",
              //                   style: TextStyle(
              //                     color: ColorsApp.black,
              //                     fontWeight: FontWeight.normal,
              //                     fontSize: Get.height < 750 ? 11 : 12,
              //                   ),
              //                   textAlign: TextAlign.justify,
              //                 ),
              //               ),
              //               const SizedBox(width: 10),
              //               // icon to delete
              //               ItemSplashWidget(
              //                 decoration: BoxDecoration(
              //                   color: ColorsApp.white,
              //                   borderRadius: BorderRadius.circular(100),
              //                 ),
              //                 onTap: () {
              //                   controller.isProgramated.value = false;
              //                   controller.dateProgramatedSelected = null;
              //                   controller.timeProgramatedSelected = null;
              //                 },
              //                 child: const Padding(
              //                   padding: EdgeInsets.all(4.0),
              //                   child: Icon(
              //                     Icons.close,
              //                     color: ColorsApp.black,
              //                   ),
              //                 ),
              //               )
              //             ],
              //           ),
              //         )
              //       : const SizedBox.shrink(),
              // ),
              // // lo mismo que el anterior pero con el borrador solo que diga esta comunicacion se guardara en borrador
              // Obx(
              //   () => controller.isDraft.value
              //       ? Container(
              //           width: Get.width,
              //           padding: const EdgeInsets.symmetric(
              //             horizontal: 15,
              //           ),
              //           margin: EdgeInsets.only(
              //             left: GlobalMemory.to.padding.left,
              //             right: GlobalMemory.to.padding.left,
              //             // top: GlobalMemory.to.padding.left,
              //           ),
              //           decoration: BoxDecoration(
              //             // color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.1),
              //             borderRadius: BorderRadius.circular(5),

              //             // elevacion
              //           ),
              //           child: Row(
              //             crossAxisAlignment: CrossAxisAlignment.center,
              //             children: [
              //               Expanded(
              //                 child: Text(
              //                   "Esta comunicación se guardará en borrador",
              //                   style: TextStyle(
              //                     color: ColorsApp.black,
              //                     fontWeight: FontWeight.normal,
              //                     fontSize: Get.height < 750 ? 11 : 12,
              //                   ),
              //                   textAlign: TextAlign.justify,
              //                 ),
              //               ),
              //               const SizedBox(width: 10),
              //               // icon to delete
              //               ItemSplashWidget(
              //                 decoration: BoxDecoration(
              //                   color: ColorsApp.white,
              //                   borderRadius: BorderRadius.circular(100),
              //                 ),
              //                 onTap: () {
              //                   controller.isDraft.value = false;
              //                 },
              //                 child: const Padding(
              //                   padding: EdgeInsets.all(4.0),
              //                   child: Icon(
              //                     Icons.close,
              //                     color: ColorsApp.black,
              //                   ),
              //                 ),
              //               )
              //             ],
              //           ),
              //         )
              //       : const SizedBox.shrink(),
              // ),
              // // si tengo algunas de las dos poner un sizedbox
              // Obx(() => SizedBox(height: controller.isProgramated.value || controller.isDraft.value ? 10 : 0)),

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
                            MyDropDownFilledWidget(
                              selected: controller.typeComSelected,
                              list: controller.typeComs,
                              haveMargin: false,
                              // color: Get.theme.colorScheme.surface,
                            ),
                            SizedBox(
                              height: GlobalMemory.to.padding.left / 2,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(() => Text(
                                      "${controller.recepts.where((element) => element.selected.value == true).length} ${controller.isPersonal ? "personal" : "estudiantes"}",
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
                            MyDropDownFilledWidget(
                              selected: controller.priorityComSelected,
                              list: controller.priorities,
                              haveMargin: false,
                              firstValidator: false,

                              // color: Get.theme.colorScheme.surface,
                            ),
                            SizedBox(
                              height: GlobalMemory.to.padding.left,
                            ),
                            if (!controller.isPersonal)
                              Row(
                                children: [
                                  Obx(
                                    () => Checkbox(
                                      value: controller.isResponse.value,
                                      onChanged: (value) {
                                        controller.isResponse.value = value!;
                                      },
                                    ),
                                  ),
                                  Text(
                                    "Permitir respuestas",
                                    style: TextStyle(
                                        color: Get.theme.colorScheme.onPrimary,
                                        fontSize: Get.height < 700
                                            ? 12
                                            : Get.height < 750
                                                ? 13
                                                : 14),
                                  ),
                                  // Botón de información para explicar esta opción
                                  GestureDetector(
                                    onTap: () => showModal(
                                        "Permitir respuestas",
                                        "Al habilitar esta opción, los representantes podrán responder a esta comunicación dentro del tiempo límite establecido."),
                                    child: Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Get.theme.colorScheme.primary
                                            .withOpacity(0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.info_outline,
                                        size: 16,
                                        color: Get.theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            // ═══════════════════════════════════════════════════════════════════
                            // SISTEMA SIMPLIFICADO: Solo respuestas individuales
                            // Se elimina la selección de tipo - todas las comunicaciones son individuales
                            // ═══════════════════════════════════════════════════════════════════
                            SizedBox(
                              height: GlobalMemory.to.padding.left,
                            ),
                            Obx(() => controller.isResponse.value
                                ? ItemSplashWidget(
                                    onTap: () => showSelectDateTime(
                                      text: "Fecha limite que pueden responder",
                                      showSubtitle: false,
                                      fecha: controller.dateEndResponse,
                                      callback:
                                          (DateTime? date, TimeOfDay? time) => {
                                        controller.dateEndResponse = date,
                                        controller.timeEndRespone = time,
                                        if (date != null)
                                          controller.fechaActivitie.value =
                                              "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm:ss").format(DateTime(date.year, date.month, date.day, time?.hour ?? date.hour, time?.minute ?? date.minute))}"
                                        else
                                          controller.fechaActivitie.value = ""
                                      },
                                      time: controller.timeEndRespone,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Get.theme.colorScheme.primary
                                          .withOpacity(0.07),
                                      borderRadius: BorderRadius.circular(5),

                                      // elevacion
                                    ),
                                    child: Container(
                                      width: Get.width,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 15),
                                      child: Text(
                                        controller.fechaActivitie.value.isEmpty
                                            ? "Seleccionar fecha limite que pueden responder"
                                            : controller.fechaActivitie.value,
                                        style: TextStyle(
                                          color:
                                              Get.theme.colorScheme.onPrimary,
                                          fontWeight: FontWeight.normal,
                                          fontSize: Get.height < 750 ? 12 : 14,
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox.shrink()),
                            SizedBox(
                              height: GlobalMemory.to.padding.left,
                            ),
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
                            //   hintText: "Escribe el contenido de la comunicación",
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
                                            ? "Escribe el contenido de la comunicación"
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
