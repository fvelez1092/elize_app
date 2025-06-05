import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/box_select_files_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/modules/widgets/pick_date_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/justification_register_controller.dart';

class JustificationRegisterView
    extends GetView<JustificationRegisterController> {
  const JustificationRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final stileTextBasic = TextStyle(
        fontSize: Get.height < 750 ? 13 : 15,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onPrimary);
    // final FocusNode focusNode = FocusNode();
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyAppBarWidget(
                text: "Registro de justificación",
                onPressedBack: () {
                  if (controller.isLoading.value) return;
                  Get.back();
                },
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(
                  children: [
                    ContainerSectionWidget(children: [
                      Text(
                        "Tipo de justificación",
                        style: stileTextBasic,
                      ),
                      SizedBox(height: Get.height < 750 ? 3 : 5),
                      MyDropDownFilledWidget(
                        list: controller.listTipoJustificativa,
                        selected: controller.tipoJustificacionSelected,
                        type: Map,
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),
                      Align(
                        alignment: Alignment.center,
                        child: Obx(() => controller
                                    .tipoJustificacionSelected.value ==
                                "1"
                            ? ElevatedButton(
                                onPressed: () => showRoomClass(context),
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    Get.theme.colorScheme.onInverseSurface,
                                  ),
                                  // sin elevacion
                                  shape: WidgetStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "seleccionar clases",
                                      style: TextStyle(
                                          color: Get.theme.colorScheme
                                              .onPrimaryContainer,
                                          fontSize: Get.height < 750 ? 14 : 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Icon(
                                      Icons.add,
                                      color: Get
                                          .theme.colorScheme.onPrimaryContainer,
                                    )
                                  ],
                                ),
                              )
                            : const SizedBox.shrink()),
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),
                      Obx(() =>
                          controller.tipoJustificacionSelected.value == "1"
                              ? printClases()
                              : const SizedBox.shrink()),
                      SizedBox(height: Get.height < 750 ? 7 : 10),
                      Text("Descripción", style: stileTextBasic),
                      SizedBox(height: Get.height < 750 ? 3 : 5),
                      TextFormField(
                        controller: controller.descriptionController,
                        // focusNode: focusNode,
                        maxLines: 5,

                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(12),
                          filled: true,
                          hintText: "Agrega la descripción de la justificación",
                          fillColor: Get.theme.colorScheme.onInverseSurface,
                        ),
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),

                      Row(
                        children: [
                          Text(
                            "Rango de fechas",
                            style: stileTextBasic,
                          ),
                          Obx(() => Checkbox(
                                value: controller.moreDyas.value,
                                onChanged: (value) {
                                  controller.dateTextfinal.value = "";
                                  controller.dateEnd = null;
                                  controller.moreDyas.value = value!;
                                },
                              )),
                        ],
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),
                      Obx(() => Text(
                          !controller.moreDyas.value
                              ? "Fecha"
                              : "fecha de inicio",
                          style: stileTextBasic)),
                      SizedBox(height: Get.height < 750 ? 3 : 5),
                      Obx(
                        () => controller.dateTextfinal.value != "dffd"
                            ? PickDateWidget(
                                dateText: controller.dateTextInitial,
                                changeDate: (DateTime? value) {
                                  controller.dateInitial =
                                      value ?? controller.dateInitial;
                                },
                                currentDate: controller.dateInitial
                                    ?.subtract(const Duration(days: 1)),
                                maxDate: controller.dateEnd
                                    ?.subtract(const Duration(days: 1)),
                              )
                            : const SizedBox.shrink(),
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),

                      Obx(() => controller.moreDyas.value
                          ? Text("fecha de fin", style: stileTextBasic)
                          : const SizedBox.shrink()),

                      Obx(() => controller.moreDyas.value
                          ? SizedBox(height: Get.height < 750 ? 3 : 5)
                          : const SizedBox.shrink()),
                      Obx(
                        () => controller.moreDyas.value &&
                                controller.dateTextInitial.value != "dffd"
                            ? PickDateWidget(
                                dateText: controller.dateTextfinal,
                                changeDate: (DateTime? value) {
                                  controller.dateEnd =
                                      value ?? controller.dateEnd;
                                },
                                currentDate: controller.dateInitial
                                    ?.add(const Duration(days: 1)),
                                minDate: controller.dateInitial
                                    ?.add(const Duration(days: 1)),
                              )
                            : const SizedBox.shrink(),
                      ),
                      SizedBox(height: Get.height < 750 ? 7 : 10),
                      Text(
                        "Evidencias",
                        style: stileTextBasic,
                      ),

                      BoxSelectFileWidget(
                        onTap: controller.pickFilesAction,
                        title: "Añadir respaldo",
                        multiple: true,
                      ),
                      // boxFile(),
                      Obx(
                        () => printFiles(),
                      )
                    ]),
                  ],
                ),
              ),
              myFloatinButton(),
              // myFloatinButton(),
            ],
          ),
        ),
      ),
    );
  }

  showRoomClass(context) {
    return Get.dialog(
      AlertDialog(
        title: const Text("Selecciona las clases"),
        content: SizedBox(
          width: Get.width * 0.8,
          height: Get.height * 0.4,
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: controller.listRoomclass.length,
                  itemBuilder: (context, index) => ListTile(
                    onTap: () {
                      if (controller.classSelected
                          .contains(controller.listRoomclass[index])) {
                        controller.classSelected
                            .remove(controller.listRoomclass[index]);
                      } else {
                        controller.classSelected
                            .add(controller.listRoomclass[index]);
                      }
                    },
                    title: Text(controller.listRoomclass[index]["asignatura"]),
                    trailing: Obx(
                      () => Checkbox(
                          value: controller.classSelected
                              .contains(controller.listRoomclass[index]),
                          onChanged: (value) {
                            if (value!) {
                              controller.classSelected
                                  .add(controller.listRoomclass[index]);
                            } else {
                              controller.classSelected
                                  .remove(controller.listRoomclass[index]);
                            }
                          }),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                  onPressed: () => Get.back(),
                  child: const Text("Aceptar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column printClases() => Column(
        children: controller.classSelected.isNotEmpty
            ? controller.classSelected
                .map((element) => Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            margin: const EdgeInsets.symmetric(vertical: 7),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: Get.theme.colorScheme.onInverseSurface),
                            child: Text(element["asignatura"]),
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          child: IconButton(
                              onPressed: () => {
                                    controller.classSelected.remove(element),
                                  },
                              icon: Icon(
                                Icons.delete,
                                color: Get.theme.colorScheme.surface,
                              )),
                        )
                      ],
                    ))
                .toList()
            : [],
      );
  Column printFiles() => Column(
        children: controller.files.isNotEmpty
            ? controller.files
                .map((element) => Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            margin: const EdgeInsets.symmetric(vertical: 7),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: Get.theme.colorScheme.onInverseSurface),
                            child: Text(element.path.split("/").last),
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          child: IconButton(
                              onPressed: () => controller.removeFile(element),
                              icon: Icon(
                                Icons.delete,
                                color: Get.theme.colorScheme.surface,
                              )),
                        )
                      ],
                    ))
                .toList()
            : [],
      );

  Container myFloatinButton() {
    return Container(
      // padding: const EdgeInsets.symmetric(horizontal: 15),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      height: 50,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            Get.theme.colorScheme.primary,
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        onPressed: () {
          // quita el focus de los textfield
          Get.focusScope!.unfocus();
          controller.registerJustification();
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text(
            //     "${valorParseado(controller.pays.values.map((e) => e).reduce((value, element) => value + element))} USD",
            //     style: TextStyle(
            //         fontSize: 20,
            //         fontWeight: FontWeight.w900,
            //         color: Get.theme.colorScheme.surface)),
            Text(
              "Enviar",
              style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontSize: Get.height < 750 ? 16 : 18,
                  fontWeight: FontWeight.bold),
            ),
            Icon(
              Icons.arrow_forward_rounded,
              color: Get.theme.colorScheme.surface,
            )
          ],
        ),
      ),
    );
  }
}
