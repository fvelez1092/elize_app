import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/attendance/daily_attendance_response_model.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/button_alert_cancel_widget.dart';
import 'package:elize/app/modules/widgets/button_alert_widget.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

modalFilesOrComent(context, {required Estudiante student, required bool activa}) {
  TextEditingController observationController = TextEditingController(
    text: student.observacion ?? "",
  );
  final habilitarDeber = student.habilitarDeber?.obs ?? false.obs;
  final habilitarPlazoExtendido = student.habilitarPlazoExtendido?.obs ?? false.obs;
  DateTime? fechaDeberExtendido = student.fechaDeberExtendido;
  TimeOfDay? timeDeberExtendido = fechaDeberExtendido != null ? TimeOfDay.fromDateTime(fechaDeberExtendido) : null;

  final dateview = "".obs;
  if (fechaDeberExtendido != null) {
    dateview.value =
        "${mapDays[fechaDeberExtendido.weekday]!.toLowerCase()} ${fechaDeberExtendido.day} de ${mapMonths[fechaDeberExtendido.month]} del ${fechaDeberExtendido.year}, ${DateFormat("HH:mm:ss").format(fechaDeberExtendido)}";
  }

  // var length = 10;
  Get.dialog(AlertDialog(
      scrollable: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      title: SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: topModal(
            title: "${student.estudiante}",
            centerTitleHeight: true,
            paddinHorizontal: 20,
            // isModalBotton: false,
          ),
        ),
      ),
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      actionsPadding: const EdgeInsets.only(right: 20, bottom: 10),
      actions: [
        const ButtonAlertCancelWidget(),
        ButtonAlertWidget(
            onPressed: () {
              if (habilitarPlazoExtendido.value && dateview.value.isEmpty) {
                showSnackBar("seleccione fecha de plazo extendido", type: TypeSnackBar.warning);
                return;
              }
              // si el habilitar deber ha cambiado, o el habilitar plazo extendido ha cambiado, o la fecha de plazo extendido ha cambiado, o el  comentario
              if ((student.habilitarDeber ?? false) != habilitarDeber.value ||
                  (student.habilitarPlazoExtendido ?? false) != habilitarPlazoExtendido.value ||
                  student.fechaDeberExtendido != fechaDeberExtendido ||
                  student.observacion != observationController.text) {
                student.changeModal = true;
              }

              student.observacion = observationController.text;
              student.habilitarDeber = habilitarDeber.value;
              student.habilitarPlazoExtendido = habilitarPlazoExtendido.value;
              student.fechaDeberExtendido = fechaDeberExtendido != null && habilitarPlazoExtendido.value
                  ? DateTime(
                      fechaDeberExtendido!.year,
                      fechaDeberExtendido!.month,
                      fechaDeberExtendido!.day,
                      timeDeberExtendido!.hour,
                      timeDeberExtendido!.minute,
                    )
                  : null;
              Get.back();
            },
            colorBtnConfirm: Get.theme.colorScheme.onPrimaryContainer,
            textBtnConfirm: "Guardar"),
      ],
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(height: Get.height < 750 ? 5 : 7),
          // const Divider(
          //   color: ColorsApp.lineDrawer,
          //   thickness: 2,
          //   height: 2,
          // ),
          // SizedBox(height: Get.height < 750 ? 7 : 10),
          if (student.comentario != null) SizedBox(height: Get.height < 750 ? 5 : 7),
          if (student.comentario != null)
            const Text("Comentario:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          if (student.comentario != null) SizedBox(height: Get.height < 750 ? 2 : 4),
          if (student.comentario != null) Text(student.comentario ?? "", style: const TextStyle(fontSize: 13)),
          if (student.archivos!.isNotEmpty) SizedBox(height: Get.height < 750 ? 5 : 7),
          if (student.archivos!.isNotEmpty)
            const Text("Archivos:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          SizedBox(height: Get.height < 750 ? 2 : 4),
          if (student.archivos!.isNotEmpty)
            SizedBox(
                height: Get.height * 0.10,
                width: double.infinity,
                // padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      ...student.archivos!.map((e) {
                        return FileHtmlWidget(
                            urlFile: e.path,
                            name: e.nombre,
                            margin: const EdgeInsets.symmetric(
                              vertical: 3.0,
                            ));
                      }),
                    ],
                  ),
                )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Comentario privado:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              SizedBox(height: Get.height < 750 ? 2 : 4),
              InputWidget(
                hintText: "Este comentario solo lo podrá ver el estudiante",
                maxLines: 2,
                controller: observationController,
                next: false,
              ),
              if (activa)
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        splashRadius: 25,
                        value: habilitarDeber.value,
                        onChanged: (value) => habilitarDeber.value = value!,
                      ),
                    ),
                    const Text("Habilitar plazo", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
              if (!activa)
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: habilitarPlazoExtendido.value,
                        onChanged: (value) => habilitarPlazoExtendido.value = value!,
                      ),
                    ),
                    const Expanded(
                        child: Text(
                      "Extender plazo de entrega",
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                    )),
                  ],
                ),
              const SizedBox(height: 5),
              Obx(() => habilitarPlazoExtendido.value
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => showSelectDateTime(
                              text: "Selecciona fecha y hora",
                              fecha: fechaDeberExtendido,
                              callback: (DateTime? date, TimeOfDay? time) {
                                fechaDeberExtendido = date;
                                timeDeberExtendido = time;
                                if (date != null && time != null) {
                                  // quiero usar el date y el time
                                  dateview.value =
                                      "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${time.format(Get.context!)}";
                                } else {
                                  dateview.value = "";
                                }
                              },
                              time: timeDeberExtendido),
                          child: Ink(
                            // decoration: BoxDecoration(
                            //   color: Get.theme.colorScheme.primary. withValues(alpha: 0.3),
                            //   borderRadius: BorderRadius.circular(5),
                            //   // elevacion
                            // ),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                              decoration: BoxDecoration(
                                color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(5),

                                // elevacion
                              ),
                              child: Text(
                                dateview.value.isEmpty ? "Seleccionar una fecha" : dateview.value,
                                style: TextStyle(
                                  color: ColorsApp.black,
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
              const SizedBox(
                height: 5,
              ),
              Obx(() => habilitarPlazoExtendido.value && dateview.value.isEmpty
                  ? Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Por favor selecciona una fecha de entrega",
                        style: TextStyle(
                          color: ColorsApp.red,
                          fontWeight: FontWeight.normal,
                          fontSize: Get.height < 750 ? 11 : 12,
                        ),
                      ),
                    )
                  : const SizedBox.shrink()),
            ],
          ),
          const SizedBox(height: 10),
        ],
      )));
}

modalQualificationAllStudents(
  context, {
  required Function(
    dynamic,
    String,
  ) onTapSave,
  required int decimal,
  required String note,
  required String observation,
  required double maxNote,
  required double minNote,
  required bool isCuantitative,
  required bool activa,
}) {
  final habilitarDeber = false.obs;
  final habilitarPlazoExtendido = false.obs;
  final dateview = "".obs;

  TextEditingController observationController = TextEditingController(
    text: observation,
  );
  TextEditingController notesController = TextEditingController(
    text: note,
  );
  final value = false.obs;
  // var length = 10;
  Get.dialog(AlertDialog(
    elevation: 0,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(20),
      ),
    ),
    title: const SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Text("Calificador rápido",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Color(0xff494949),
            ))),
    content: SizedBox(
      width: Get.width * 0.4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isCuantitative
              ? InputWidget(
                  hintText: "Escribe una calificación",
                  maxLines: 1,
                  controller: notesController,
                  next: false,
                  inputsFormaters: [
                    // ignore: prefer_interpolation_to_compose_strings
                    FilteringTextInputFormatter.allow(RegExp(r'^(\d+)?\.?\d{0,' + decimal.toString() + '}')),
                  ],
                  onChangeF:
                      // que no permita numeros mayores a 10
                      (value) {
                    // si la cadena esta vacia
                    if (value.isEmpty) return;
                    if (double.parse(value) > maxNote) {
                      notesController.text = maxNote.toString();
                      // cursor al final
                      notesController.selection =
                          TextSelection.fromPosition(TextPosition(offset: notesController.text.length));
                    }
                    // nota minima
                    if (double.parse(value) < minNote) {
                      notesController.text = minNote.toString();
                      // cursor al final
                      notesController.selection =
                          TextSelection.fromPosition(TextPosition(offset: notesController.text.length));
                    }
                  },
                  typeKeyboard: TextInputType.number,
                  textAlign: TextAlign.center,
                )
              : Obx(() => Center(child: Checkbox(value: value.value, onChanged: (valuec) => value.value = valuec!))),
          const SizedBox(height: 5),
          InputWidget(
            hintText: "Escribe una observación (opcional)",
            maxLines: 2,
            controller: observationController,
            next: false,
          ),
          const SizedBox(
            height: 5,
          ),
          Obx(() => habilitarPlazoExtendido.value && dateview.value.isEmpty
              ? Align(
                  alignment: Alignment.center,
                  child: Text(
                    "por favor, selecciona una fecha de entrega",
                    style: TextStyle(
                      color: ColorsApp.red,
                      fontWeight: FontWeight.normal,
                      fontSize: Get.height < 750 ? 11 : 12,
                    ),
                  ),
                )
              : const SizedBox.shrink()),
          const SizedBox(height: 10),
        ],
      ),
    ),
    actions: [
      const ButtonAlertCancelWidget(),
      ButtonAlertWidget(
        onPressed: () {
          var habilitarDeberValue = habilitarDeber.value;
          var habilitarPlazoExtendidoValue = habilitarPlazoExtendido.value;
          if (habilitarDeberValue || habilitarPlazoExtendidoValue) {
            if (habilitarPlazoExtendidoValue && dateview.value.isEmpty) {
              showSnackBar("seleccione fecha de plazo extendido", type: TypeSnackBar.warning);
              return;
            }
          } else {
            if (isCuantitative ? notesController.text.isEmpty : false) {
              showSnackBar("debes agregar una calificación", type: TypeSnackBar.warning);
              return;
            }
          }
          onTapSave(
            isCuantitative ? notesController.text : value.value,
            observationController.text,
          );
          Get.back();
        },
        colorBtnConfirm: Get.theme.colorScheme.onPrimaryContainer,
      )
    ],
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    actionsPadding: const EdgeInsets.only(right: 20, bottom: 10),
  ));
}

modalHabilitarAllStudents(
  context, {
  required Function(
    bool,
    bool,
    DateTime?,
    TimeOfDay?,
  ) onTapSave,
  required bool activa,
}) {
  final habilitarDeber = false.obs;
  final habilitarPlazoExtendido = false.obs;
  DateTime? fechaDeberExtendido;
  TimeOfDay? timeDeberExtendido;
  final dateview = "".obs;

  // var length = 10;
  Get.dialog<void>(AlertDialog(
    elevation: 0,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(20),
      ),
    ),
    title: const SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Text("Calificador rápido",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Color(0xff494949),
            ))),
    content: SizedBox(
      width: Get.width * 0.4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (activa)
            Row(
              children: [
                Obx(
                  () => Checkbox(
                    splashRadius: 25,
                    value: habilitarDeber.value,
                    onChanged: (value) => habilitarDeber.value = value!,
                  ),
                ),
                const Text("Habilitar plazo", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              ],
            ),
          if (!activa) ...[
            Row(
              children: [
                Obx(
                  () => Checkbox(
                    value: habilitarPlazoExtendido.value,
                    onChanged: (value) => habilitarPlazoExtendido.value = value!,
                  ),
                ),
                const Expanded(
                    child: Text(
                  "Extender plazo de entrega",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                )),
              ],
            ),
            const SizedBox(height: 5),
            Obx(() => habilitarPlazoExtendido.value
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => showSelectDateTime(
                            text: "Selecciona fecha y hora",
                            fecha: fechaDeberExtendido,
                            callback: (DateTime? date, TimeOfDay? time) {
                              fechaDeberExtendido = date;
                              timeDeberExtendido = time;
                              if (date != null && time != null) {
                                dateview.value =
                                    "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm:ss").format(date)}";
                              } else {
                                dateview.value = "";
                              }
                            },
                            time: timeDeberExtendido),
                        child: Ink(
                          // decoration: BoxDecoration(
                          //   color: Get.theme.colorScheme.primary. withValues(alpha: 0.3),
                          //   borderRadius: BorderRadius.circular(5),
                          //   // elevacion
                          // ),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.onPrimaryContainer. withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(5),

                              // elevacion
                            ),
                            child: Text(
                              dateview.value.isEmpty ? "Seleccionar una fecha" : dateview.value,
                              style: TextStyle(
                                color: ColorsApp.black,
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
            const SizedBox(height: 5),
            Obx(() => habilitarPlazoExtendido.value && dateview.value.isEmpty
                ? Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Por favor selecciona una fecha de entrega",
                      style: TextStyle(
                        color: ColorsApp.red,
                        fontWeight: FontWeight.normal,
                        fontSize: Get.height < 750 ? 11 : 12,
                      ),
                    ),
                  )
                : const SizedBox.shrink()),
            const SizedBox(height: 5),
          ]
        ],
      ),
    ),
    actions: [
      const ButtonAlertCancelWidget(),
      ButtonAlertWidget(
        onPressed: () {
          var habilitarDeberValue = habilitarDeber.value;
          var habilitarPlazoExtendidoValue = habilitarPlazoExtendido.value;
          if (habilitarDeberValue || habilitarPlazoExtendidoValue) {
            if (habilitarPlazoExtendidoValue && dateview.value.isEmpty) {
              showSnackBar("seleccione fecha de plazo extendido", type: TypeSnackBar.warning);
              return;
            }
          }
          onTapSave(
            habilitarDeberValue,
            habilitarPlazoExtendidoValue,
            fechaDeberExtendido,
            timeDeberExtendido,
          );
          Get.back();
        },
        textBtnConfirm: "Agregar",
      )
    ],
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    actionsPadding: const EdgeInsets.only(right: 20, bottom: 10),
  ));
}

void showModalRoles({required List<Rol> roles, required indexPeriod}) {
  Get.dialog(
    AlertDialog(
      // elevation: 1,
      backgroundColor: Get.theme.colorScheme.inverseSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      title: const Text(
        "Roles",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w900,
          color: Color(0xff494949),
        ),
      ),
      content: SizedBox(
        height: 160,
        width: Get.width * 0.6,
        child: ListView.builder(
          itemCount: roles.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // controller.onTapCard(index);
                dashboardController.onTapCardChangeRepresentativeRole(
                  index: index,
                  indexPeriod: indexPeriod,
                );
              },
              child: CardRepresentateWidget(
                names: GlobalMemory.to.periods[indexPeriod].roles[index].rol,
                isSelected:
                    GlobalMemory.to.periodSelected.idperiodo == GlobalMemory.to.periods[indexPeriod].idperiodo &&
                        GlobalMemory.to.periods[indexPeriod].roles[index].idrol == GlobalMemory.to.rol.idrol,
              ),
            );
          },
        ),
      ),
      // actions: [
      //   TextButton(
      //     onPressed: () {
      //       Get.back();
      //     },
      //     child: const Text(
      //       "Cerrar",
      //       style: TextStyle(
      //         fontSize: 14,
      //         fontWeight: FontWeight.w700,
      //         color: Color(0xff494949),
      //       ),
      //     ),
      //   ),
      // ],
    ),
  );
}

void editAttendance(
  BuildContext context, {
  required String observation,
  required bool state,
  // funcion que debuelve un bool
  required Function onTapSave,
  required TextEditingController controllerToEdit,
  required RxBool stateToEdit,
  required RxString attendanceSelected,
  required List<dynamic> attendance,
  required List<StudentAttendance> studentsAtendance,
}) {
  var textEditingController = TextEditingController(text: observation);
  var stateValue = state.obs;
  var allAttendance = false.obs;
  // alert que muestre un input y un switch de las asistencia
  Get.dialog(
    AlertDialog(
      elevation: 0,
      title: SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: topModal(title: "Modificar asistencia", divider: false, centerTitleHeight: true, paddingZero: true
              // isModalBotton: false,
              ),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            InputWidget(
              hintText: "Observación",
              controller: textEditingController,
              // color: Get.theme.colorScheme.onInverseSurface,
              next: false,
            ),
            const SizedBox(height: 10),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text("Todas las asistencias:", style: TextStyle(color: Get.theme.colorScheme.onSurface)),
                Obx(() => Switch(
                    value: allAttendance.value,
                    onChanged: (value) {
                      allAttendance.value = value;
                    })),
              ],
            ),
            Obx(
              () => allAttendance.value
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Asistencias:", style: TextStyle(color: Get.theme.colorScheme.onSurface, fontSize: 14)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: MyDropDownFilledWidget(
                            height: 50,
                            selected: attendanceSelected,
                            list: attendance,
                            color: Get.theme.colorScheme.surface,
                            haveMargin: false,
                            fontWeight: FontWeight.bold,
                            // onTap: controller.removeOverlay,
                            textLoading: "Filtros",
                            // haveMargin: false,
                            // height: 20,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text("Estado:", style: TextStyle(color: Get.theme.colorScheme.onSurface)),
                Obx(() => Switch(
                    value: stateValue.value,
                    onChanged: (value) {
                      stateValue.value = value;
                    })),
              ],
            ),
          ],
        ),
      ),
      actions: [
        const ButtonAlertCancelWidget(),
        ButtonAlertWidget(
          onPressed: () async {
            Get.back();
            controllerToEdit.text = textEditingController.text;
            stateToEdit.value = stateValue.value;
            // for (var i = 0; i < attendance.length; i++) {
            if (allAttendance.value)
              // ignore: curly_braces_in_flow_control_structures
              for (var indexStudent = 0; indexStudent < studentsAtendance.length; indexStudent++) {
                studentsAtendance[indexStudent].idtipoAsistenciaSelected =
                    attendance[int.parse(attendanceSelected.value)]["id"];
              }
            // }
            var response = await onTapSave();
            if (!response) {
              // rehacer el cambio
              controllerToEdit.text = observation;
              stateToEdit.value = state;
            }
          },
          textBtnConfirm: "Modificar",
        ),
      ],
      titlePadding: const EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 0),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      actionsPadding: const EdgeInsets.only(right: 20, bottom: 15),
    ),
  );
}
