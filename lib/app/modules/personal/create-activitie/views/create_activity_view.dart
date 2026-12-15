import 'package:elize/app/modules/utils/html_content_utils.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/add_files_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/create_activity_controller.dart';

class CreateActivityView extends GetView<CreateActivityController> {
  const CreateActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return SafeArea(
      child: PopScope(
        canPop: false,
        onPopInvoked: (value) {
          if (value) return;
          !controller.isLoading.value ? Get.back() : null;
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              MyAppBarWidget(
                text:
                    "${controller.edit != null ? "Modificar" : "Crear"} actividad",
                onPressedBack: () {
                  // if (controller.isLoading.value) return;
                  Get.back();
                },
                actions: [
                  InkWell(
                    onTap: () async {
                      if (controller.isLoading.value) return;
                      var response = await confirmAlert(
                          text: "¿Está seguro de registrar la actividad?");
                      if (response == true) {
                        controller.createActivitie();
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
                          child: Text("Programar actividad"),
                          onTap: () async => {
                                await 0.3.delay(),
                                // si tengo un foco de teclado cerrarlo
                                // si el widget esta montado
                                // ignore: use_build_context_synchronously
                                if (FocusScope.of(context).hasFocus)
                                  FocusScope.of(context).unfocus(),
                                // Get.back(),
                                // showModal("title", "message"),
                                showSelectDateTime(
                                    text: "Programar actividad",
                                    fecha: controller.dateProgramatedSelected,
                                    callback: (DateTime? date,
                                            TimeOfDay? time) =>
                                        {
                                          controller.isProgramated.value =
                                              false,
                                          controller.isProgramated.value = true,

                                          controller.dateProgramatedSelected =
                                              date,
                                          controller.timeProgramatedSelected =
                                              time,
                                          controller.isProgramated.value =
                                              date != null && time != null
                                          // controller.fechaActivitie.text = "${date.day}/${date.month}/${date.year} ${time.format(Get.context!)}"
                                        },
                                    time: controller.timeProgramatedSelected),
                              })
                    ],
                  ),
                ],
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(
                    margin: GlobalMemory.to.padding,
                    isContainer: true,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ContainerSectionWidget(
                      // children:
                      // myChildren(),
                      Obx(
                        () => controller.isProgramated.value
                            ? Container(
                                width: Get.width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 12),
                                margin: EdgeInsets.only(
                                  left: GlobalMemory.to.padding.left,
                                  right: GlobalMemory.to.padding.left,
                                  top: GlobalMemory.to.padding.left,
                                ),
                                decoration: BoxDecoration(
                                  // color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(5),

                                  // elevacion
                                ),
                                child: Text(
                                  "Actividad programada para el ${mapDays[controller.dateProgramatedSelected!.weekday]!.toLowerCase()} ${controller.dateProgramatedSelected!.day} de ${mapMonths[controller.dateProgramatedSelected!.month]} del ${controller.dateProgramatedSelected!.year} a las ${DateFormat("HH:mm:ss").format(DateTime(controller.dateProgramatedSelected!.year, controller.dateProgramatedSelected!.month, controller.dateProgramatedSelected!.day, controller.timeProgramatedSelected!.hour, controller.timeProgramatedSelected!.minute))}",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.onSurface,
                                    fontWeight: FontWeight.normal,
                                    fontSize: Get.height < 750 ? 11 : 12,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: GlobalMemory.to.padding.left,
                            vertical: GlobalMemory.to.padding.left),
                        child: Form(
                          key: controller.formKey,
                          child: Column(
                            children: myChildren1(),
                          ),
                        ),
                      ),
                      Divider(
                        color: Get.theme.colorScheme.inverseSurface,
                        thickness: 3,
                        height: 3,
                      ),
                      Obx(
                        () => Padding(
                          padding: EdgeInsets.only(
                            left: GlobalMemory.to.padding.left,
                            top: GlobalMemory.to.padding.left,
                            right: GlobalMemory.to.padding.left,
                            bottom: !controller.showVirtualCalendar.value
                                ? GlobalMemory.to.padding.left
                                : 0,
                          ),
                          child: RowCheckWidget(
                            value: controller.showVirtualCalendar,
                            tooltipText:
                                "Si activas esta casilla, la actividad se mostrará en la agenda virtual",
                            // child: textRowCheck("Esta actividad se mostrará en la agenda virtual"),
                            child: textRowCheck(
                                "Mostrar actividad en la agenda virtual del representante y estudiante"),
                          ),
                        ),
                      ),
                      Obx(
                        () => controller.showVirtualCalendar.value
                            ? Padding(
                                padding: EdgeInsets.only(
                                    left: GlobalMemory.to.padding.left,
                                    bottom: GlobalMemory.to.padding.left,
                                    right: GlobalMemory.to.padding.left),
                                child: Column(
                                  children: myChildren2(),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Divider(
                        color: Get.theme.colorScheme.inverseSurface,
                        thickness: 3,
                        height: 3,
                      ),
                      Obx(
                        () => Padding(
                          padding: controller.studentSelected.value == "1"
                              ? EdgeInsets.only(
                                  left: GlobalMemory.to.padding.left,
                                  right: GlobalMemory.to.padding.left,
                                  top: GlobalMemory.to.padding.left)
                              : EdgeInsets.symmetric(
                                  horizontal: GlobalMemory.to.padding.left,
                                  vertical: GlobalMemory.to.padding.left),
                          child: Column(
                            children: myChildren3(),
                          ),
                        ),
                      ),
                      Divider(
                        color: Get.theme.colorScheme.inverseSurface,
                        thickness: 3,
                        height: 3,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: GlobalMemory.to.padding.left,
                            vertical: GlobalMemory.to.padding.left),
                        child: Obx(
                          () => Column(
                            children: myChildren4(
                                showActivity:
                                    controller.showVirtualCalendar.value),
                          ),
                        ),
                      ),
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }

  // wrap with absorber pointer

  List<Widget> myChildren3() {
    return [
      EnableWidget(
        absorber: controller.edit != null,
        child: MyDropDownFilledWidget(
            selected: controller.studentSelected,
            list: controller.students,
            type: Map,
            haveMargin: false),
      ),
      controller.studentSelected.value == "1"
          ? EnableWidget(
              absorber: controller.edit != null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Obx(() => Text(
                        "${controller.studentsPick.where((element) => element.selected.value == true).length} estudiantes seleccionados",
                        style: TextStyle(
                          color: Get.theme.colorScheme.onSurface,
                          fontWeight: FontWeight.normal,
                          fontSize: Get.height < 750 ? 11 : 12,
                        ),
                      )),
                  TextButton(
                    onPressed: () => controller.pickStudents(),
                    style: TextButton.styleFrom(
                      foregroundColor: Get.theme.colorScheme.onPrimaryContainer,
                      // backgroundColor: ColorsApp.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                    ),
                    child: Obx(
                      () => controller.studenPickLoading.value
                          ? const CircularProgressIndicator()
                          : Text("Agregar",
                              style: TextStyle(
                                  // color: Get.theme.colorScheme.onPrimaryContainer,
                                  )),
                    ),
                  ),
                ],
              ),
            )
          : const SizedBox.shrink()
    ];
  }

  List<Widget> myChildren4({required bool showActivity}) {
    if (!showActivity) {
      return [
        RowCheckWidget(
            withoutHeight: true,
            value: controller.isCalificable,
            tooltipText:
                "Si activas esta casilla, la actividad será parte de la lista de actividades a calificar, de lo contrario no la podrás calificar",
            child: Obx(() => controller.isCalificable.value
                ? MyDropDownFilledWidget(
                    selected: controller.modeCalificationSelected,
                    list: controller.modeCalification,
                    type: Map,
                    haveMargin: false)
                : textRowCheck(
                    "Calificable",
                  )))
      ];
    }
    return [
      RowCheckWidget(
          withoutHeight: true,
          value: controller.isCalificable,
          tooltipText:
              "Si activas esta casilla, la actividad será parte de la lista de actividades a calificar, de lo contrario no la podrás calificar",
          child: Obx(() => controller.isCalificable.value
              ? MyDropDownFilledWidget(
                  selected: controller.modeCalificationSelected,
                  list: controller.modeCalification,
                  type: Map,
                  haveMargin: false)
              : textRowCheck(
                  "Calificable",
                ))),
      SizedBox(height: Get.height < 750 ? 5 : 7),
      RowCheckWidget(
        value: controller.showCalicationCalendar,
        tooltipText:
            "Si activas esta casilla, la calificación se mostrará en la agenda virtual una vez finalizada y calificada la actividad",
        child: textRowCheck("Mostrar calificación en la agenda virtual"),
      ),
      RowCheckWidget(
        value: controller.canUploadFiles,
        tooltipText:
            "Si activas esta casilla, estás habilitando para que los estudiantes suban archivos antes de finalizar la fecha de entrega de la actividad",
        child: textRowCheck("Permite subir archivos en esta actividad"),
      ),
      RowCheckWidget(
        value: controller.canUploadComment,
        tooltipText:
            "Si activas esta casilla, estás habilitando para que los estudiantes realicen comentarios antes de finalizar la fecha de entrega de la actividad",
        child: textRowCheck("Permite realizar comentarios"),
      ),
      // switch stated activitie
      Row(
        children: [
          Obx(
            () => Switch(
                value: controller.state.value,
                onChanged: (value) => controller.state.value = value),
          ),
          // const SizedBox(width: 10),
          textRowCheck("Estado de la actividad"),
        ],
      ),
    ];
  }

  Text textRowCheck(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Get.theme.colorScheme.onSurface,
        fontWeight: FontWeight.normal,
        fontSize: Get.height < 750 ? 11 : 12,
      ),
    );
  }

  List<Widget> myChildren2() {
    return [
      // SizedBox(height: Get.height < 750 ? 6 : 8),
      EnableWidget(
        absorber: controller.edit != null && controller.edit?.comunicado != null
            ? !controller.edit!.comunicado!
                ? false
                : true
            : false,
        child: RowCheckWidget(
          value: controller.sendComunication,
          // enabled: controller.edit != null && controller.edit?.comunicado != null
          //     ? controller.edit!.comunicado!
          //         ? false
          //         : true
          //     : true,
          tooltipText:
              "Si activas esta casilla, se comunicará en la agenda virtual indicando que tiene una actividad por hacer, al momento de registrar o programada la actividad. ¡Recuerda que esto solo funciona mientras la actividad se muestre en la agenda virtual!",
          child: textRowCheck("Enviar comunicación"),
        ),
      ),

      // SizedBox(height: Get.height < 750 ? 6 : 8),
      RowCheckWidget(
        value: controller.setDeadline,
        tooltipText:
            "Si activas esta casilla, la actividad se habilitará para que los estudiantes puedan subir sus trabajos realizados hasta la fecha establecida, de lo contrario la actividad se mostrará como finalizada",
        child: textRowCheck("Establecer fecha de entrega"),
      ),
      Obx(() => SizedBox(
          height: !controller.setDeadline.value
              ? 0
              : Get.height < 750
                  ? 2
                  : 4)),
      Obx(() => controller.setDeadline.value
          ? ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => showSelectDateTime(
                    text: "Fecha de entrega de la actividad",
                    fecha: controller.dateActivitieSelected,
                    callback: (DateTime? date, TimeOfDay? time) => {
                      controller.dateActivitieSelected = date,
                      controller.timeActivitieSelected = time,
                      if (date != null && time != null)
                        controller.fechaActivitie.value =
                            "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm:ss").format(DateTime(date.year, date.month, date.day, time.hour, time.minute))}"
                      else
                        controller.fechaActivitie.value = ""
                    },
                    time: controller.timeActivitieSelected,
                  ),
                  child: Ink(
                    // decoration: BoxDecoration(
                    //   color: Get.theme.colorScheme.primary. withValues(alpha: 0.3),
                    //   borderRadius: BorderRadius.circular(5),
                    //   // elevacion
                    // ),
                    child: Container(
                      width: Get.width,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 12),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.primary. withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(5),

                        // elevacion
                      ),
                      child: Text(
                        controller.fechaActivitie.value.isEmpty
                            ? "Seleccionar fecha de entrega"
                            : controller.fechaActivitie.value,
                        style: TextStyle(
                          color: Get.theme.colorScheme.onSurface,
                          fontWeight: FontWeight.normal,
                          fontSize: Get.height < 750 ? 11 : 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          : const SizedBox.shrink()),
      //  quiero hacer un validador que no tenga un widget de flutter como el textformfield
      //  y que se pueda validar con el formkey

      Obx(() => controller.setDeadline.value &&
              controller.fechaActivitie.value.isEmpty
          ? Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Por favor selecciona una fecha de entrega ",
                style: TextStyle(
                  color: ColorsApp.red,
                  fontWeight: FontWeight.normal,
                  fontSize: Get.height < 750 ? 11 : 12,
                ),
              ),
            )
          : const SizedBox.shrink()),
    ];
  }

  List<Widget> myChildren1() {
    return [
      if (!controller.inSubject)
        MyDropDownFilledWidget(
          selected: controller.curseParaleloSelected,
          list: controller.curseParalelo,
          haveMargin: false,
          onChanged: controller.onChangeCurseParalelo,
        ),
      if (!controller.inSubject) SizedBox(height: Get.height < 750 ? 6 : 8),
      if (!controller.inSubject)
        MyDropDownFilledWidget(
            selected: controller.subjectSelected,
            list: controller.subjects,
            haveMargin: false),
      if (!controller.inSubject) SizedBox(height: Get.height < 750 ? 6 : 8),
      if (!controller.inSubject)
        MyDropDownFilledWidget(
            selected: controller.modalityPartialSelected,
            list: controller.modalityPartial,
            haveMargin: false),
      if (!controller.inSubject) SizedBox(height: Get.height < 750 ? 6 : 8),
      InputWidget(
        hintText: "Escribe el nombre de una actividad",
        controller: controller.nameActivitie,
        next: false,
        validator: (value) {
          if (value!.isEmpty) return "Este campo es obligatorio";
          return null;
        },
      ),
      SizedBox(height: Get.height < 750 ? 6 : 8),
      MyDropDownFilledWidget(
          selected: controller.parameterCalificationSelected,
          list: controller.parameterCalification,
          haveMargin: false),
      SizedBox(height: Get.height < 750 ? 8 : 10),
      // InputWidget(
      //   hintText: "Agrega las directrices para realizar la actividad",
      //   controller: controller.instructions,
      //   maxLines: 2,
      //   next: false,
      // ),
      // Align(
      //   alignment: Alignment.centerLeft,
      //   child: Text("Instrucciones para realizar la actividad:",
      //       style: TextStyle(
      //         color: ColorsApp.black,
      //         fontWeight: FontWeight.normal,
      //         fontSize: Get.height < 750 ? 12 : 14,
      //       )),
      // ),
      // SizedBox(height: Get.height < 750 ? 6 : 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            splashColor: Colors.transparent,
            onTap: () async {
              var resp = await Get.toNamed(Routes.htmlEditor,
                  arguments: controller.instructions.value);
              controller.instructions.value = resp;
            },
            child: Ink(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primary. withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(5),
                  // elevacion
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Obx(() => HtmlWidget(
                      HtmlContentUtils.formatForDisplay(
                          controller.instructions.value),
                      textStyle: controller.instructions.value.isEmpty
                          ? TextStyle(
                              color: Get.theme.colorScheme.onPrimary
                                  . withValues(alpha: 0.8),
                              fontWeight: FontWeight.normal,
                              fontSize: Get.height < 750 ? 11 : 12,
                            )
                          : null,
                    )),
              ),
            ),
          ),
        ),
      ),
      // SizedBox(height: Get.height < 750 ? 6 : 8),
      // MyButtonWidget(
      //     onPressed: () async {
      //       var resp = await Get.toNamed(Routes.HTML_EDITOR);
      //       controller.instructions.value = resp;
      //     },
      //     text: "Modificar"),
      SizedBox(height: Get.height < 750 ? 8 : 10),
      // if (controller.edit == null)
      AddFilesWidget(
        pickFilesAction: controller.pickFilesAction,
        files: controller.files,
        filesOld: controller.filesOldView,
        removeFile: controller.removeFile,
        removeFilesOld: controller.remofeFileOld,
        showTotalWeight: true,
        text: "Agregar archivo (opcional)",
        onlyOne: true,
      ),
      // if (controller.edit != null)
      //   FileHtmlWidget(
      //     name: controller.files.isEmpty
      //         ? "Agregar archivo de instrucciones (opcional)"
      //         : controller.files[0].path.split("/").last,
      //     urlFile: controller.files.isEmpty ? "" : controller.files[0].path,
      //     isDark: true,
      //   )
    ];
  }
}
