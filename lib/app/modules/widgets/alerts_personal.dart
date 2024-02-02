import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

modalFilesOrComent(context, {required Estudiante student, required bool activa, required bool entrego}) {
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
        "${mapDays[fechaDeberExtendido.weekday]!.toLowerCase()} ${fechaDeberExtendido.day} de ${mapMonths[fechaDeberExtendido.month]} del ${fechaDeberExtendido.year}, ${DateFormat.jm().format(DateTime(fechaDeberExtendido.year, fechaDeberExtendido.month, fechaDeberExtendido.day, fechaDeberExtendido.hour, fechaDeberExtendido.minute))}";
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
            title: "Archivos y comentarios",
            subtitle: "De: ${student.estudiante}",
            // paddingZero: true,
            // divider: true,
          ),
        ),
      ),
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      actionsPadding: const EdgeInsets.only(right: 20, bottom: 10),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: const Text(
            "Cancelar",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xff494949),
            ),
          ),
        ),
        TextButton(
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
          style: TextButton.styleFrom(
            backgroundColor: Get.theme.colorScheme.onPrimaryContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child: Text(
            "Guardar",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.surface,
            ),
          ),
        ),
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
                height: Get.height * 0.19,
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
                      }).toList(),
                    ],
                  ),
                )),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Observaciones:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              SizedBox(height: Get.height < 750 ? 2 : 4),
              InputWidget(
                hintText: "escriba una observación para el estudiante",
                maxLines: 2,
                controller: observationController,
                next: false,
              ),
              if (activa && entrego)
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        splashRadius: 25,
                        value: habilitarDeber.value,
                        onChanged: (value) => habilitarDeber.value = value!,
                      ),
                    ),
                    const Text("Habilitar deber", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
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
                      "Habilitar plazo extendido",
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
                                      "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat.jm().format(DateTime(date.year, date.month, date.day, time.hour, time.minute))}";
                                } else {
                                  dateview.value = "";
                                }
                              },
                              time: timeDeberExtendido),
                          child: Ink(
                            // decoration: BoxDecoration(
                            //   color: Get.theme.colorScheme.primary.withOpacity(0.3),
                            //   borderRadius: BorderRadius.circular(5),
                            //   // elevacion
                            // ),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                              decoration: BoxDecoration(
                                color: Get.theme.colorScheme.onPrimaryContainer.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(5),

                                // elevacion
                              ),
                              child: Text(
                                dateview.value.isEmpty ? "Seleccionar fecha para plazo extendido" : dateview.value,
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
                        "por favor, selecciona una fecha de entrega",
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

void showModalRoles({required List<Rol> roles, required indexPeriod}) {
  Get.dialog(
    AlertDialog(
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
