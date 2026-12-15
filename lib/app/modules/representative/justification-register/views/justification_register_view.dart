import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/box_select_files_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/modules/representative/justification-register/widgets/parcial_selector_widget.dart';
import 'package:elize/app/modules/representative/justification-register/widgets/clase_selector_widget.dart';
import 'package:elize/app/modules/representative/justification-register/widgets/validated_date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/justification_register_controller.dart';

class JustificationRegisterView
    extends GetView<JustificationRegisterController> {
  const JustificationRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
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
        backgroundColor: Colors.transparent,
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
                      // Selector de Parcial (deshabilitado si viene pre-seleccionado)
                      Obx(() => ParcialSelectorWidget(
                        parciales: controller.partials,
                        selectedParcial: controller.selectedPartial.value,
                        onChanged: controller.onParcialChanged,
                        isLoading: controller.isLoadingPartials.value,
                        enabled: !controller.isLoading.value && !controller.isParcialPreselected.value,
                      )),
                      
                      SizedBox(height: Get.height < 750 ? 15 : 20),
                      
                      // Tipo de justificación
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
                      
                      SizedBox(height: Get.height < 750 ? 15 : 20),
                      
                      // Selector de Clase (solo para tipo 2 = índice "1")
                      Obx(() => controller.tipoJustificacionSelected.value == "1"
                        ? Column(
                            children: [
                              ClaseSelectorWidget(
                                clases: controller.clasesInfo,
                                selectedClase: controller.selectedClase.value,
                                onChanged: controller.onClaseChanged,
                                isLoading: controller.isLoadingClases.value,
                                enabled: !controller.isLoading.value && controller.selectedPartial.value != null,
                              ),
                              SizedBox(height: Get.height < 750 ? 15 : 20),
                            ],
                          )
                        : const SizedBox.shrink()),
                      // Descripción
                      Text("Descripción", style: stileTextBasic),
                      SizedBox(height: Get.height < 750 ? 3 : 5),
                      TextFormField(
                        controller: controller.descriptionController,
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
                      
                      SizedBox(height: Get.height < 750 ? 15 : 20),

                      // Selector de fechas validado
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
                      
                      // Fecha inicial validada
                      Obx(() => ValidatedDatePickerWidget(
                        label: !controller.moreDyas.value ? "Fecha" : "Fecha de inicio",
                        selectedDate: controller.dateTextInitial.value,
                        onTap: () => controller.selectInitialDate(context),
                        enabled: !controller.isLoading.value && 
                                controller.selectedPartial.value != null &&
                                (controller.tipoJustificacionSelected.value != "1" || 
                                 controller.selectedClase.value != null),
                        firstDate: controller.minDate,
                        lastDate: controller.maxDate,
                        validateDate: controller.isInvalidDate,
                      )),
                      
                      SizedBox(height: Get.height < 750 ? 7 : 10),

                      // Fecha final validada (solo si está habilitado el rango)
                      Obx(() => controller.moreDyas.value
                          ? Column(
                              children: [
                                ValidatedDatePickerWidget(
                                  label: "Fecha de fin",
                                  selectedDate: controller.dateTextfinal.value,
                                  onTap: () => controller.selectFinalDate(context),
                                  enabled: !controller.isLoading.value && 
                                          controller.dateInitialIsSelected.value &&
                                          controller.selectedPartial.value != null &&
                                          (controller.tipoJustificacionSelected.value != "1" || 
                                           controller.selectedClase.value != null),
                                  firstDate: controller.dateInitial,
                                  lastDate: controller.maxDate,
                                  validateDate: controller.isInvalidDate,
                                ),
                                SizedBox(height: Get.height < 750 ? 7 : 10),
                              ],
                            )
                          : const SizedBox.shrink()),
                      
                      // Información sobre fechas válidas
                      Obx(() {
                        final tipoJustificacion = controller.getTipoJustificacionId(controller.tipoJustificacionSelected.value);
                        String infoText = "";
                        
                        if (controller.selectedPartial.value != null) {
                          if (tipoJustificacion == 1) {
                            infoText = "Solo días laborables dentro del parcial seleccionado";
                          } else if (tipoJustificacion == 2 && controller.selectedClase.value != null) {
                            infoText = "Solo días que coinciden con el horario de la materia seleccionada";
                          } else if (tipoJustificacion == 2) {
                            infoText = "Selecciona una materia para habilitar las fechas";
                          }
                        } else {
                          infoText = "Selecciona un parcial para habilitar las fechas";
                        }
                        
                        return infoText.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Get.theme.colorScheme.primary. withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Get.theme.colorScheme.primary. withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      size: 16,
                                      color: Get.theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        infoText,
                                        style: TextStyle(
                                          fontSize: Get.height < 750 ? 11 : 12,
                                          color: Get.theme.colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink();
                      }),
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
