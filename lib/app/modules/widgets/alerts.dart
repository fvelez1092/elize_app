import 'package:elize/app/data/models/representative/calendar_model_response.dart';
import 'package:elize/app/data/models/representative/class_schedule_response_model.dart';
import 'package:elize/app/modules/widgets/button_alert_cancel_widget.dart';
import 'package:elize/app/modules/widgets/button_alert_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

void showModal(String title, String message, {TextStyle? styleTilte, TextStyle? styleMessage}) {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      contentPadding: const EdgeInsets.all(30),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: styleTilte ?? const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(message, style: styleMessage ?? const TextStyle(fontWeight: FontWeight.normal)),
          const SizedBox(height: 20),
          MyButtonWidget(
            onPressed: () {
              Get.back();
            },
            text: "Entendido",
          )
        ],
      ),
    ),
  );
}

enum TypeSnackBar { error, success, warning, info }

void showModalEvent(Event event) {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      contentPadding: const EdgeInsets.all(30),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(event.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          HtmlWidget(event.descripcion),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("Fecha de inicio: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('dd/MM/yyyy').format(event.fechaInicio)),
            ],
          ),
          Row(
            children: [
              const Text("hora de inicio: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('HH:mm').format(event.fechaInicio)),
            ],
          ),
          Row(
            children: [
              const Text("Fecha de fin: ", style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('dd/MM/yyyy').format(event.fechaFin)),
            ],
          ),
          const SizedBox(height: 20),
          MyButtonWidget(
            onPressed: () {
              Get.back();
            },
            text: "Entendido",
          )
        ],
      ),
    ),
  );
}

void showSnackBar(String message, {required TypeSnackBar type}) {
  // si tengo un snackbar abierto lo cierro
  if (ScaffoldMessenger.of(Get.context!).mounted) {
    ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
  }
  ScaffoldMessenger.of(Get.context!).showSnackBar(
    SnackBar(
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(
                child: Text(
              message,
              style: const TextStyle(fontSize: 14),
            )),
            if (type != TypeSnackBar.info)
              const SizedBox(
                width: 10,
              ),
            if (type != TypeSnackBar.info)
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
                },
                child: Text(
                  "Entendido",
                  style: TextStyle(
                    fontSize: 14,
                    color: type == TypeSnackBar.error
                        ? ColorsApp.danger
                        : type == TypeSnackBar.success
                            ? ColorsApp.success
                            : type == TypeSnackBar.warning
                                ? ColorsApp.warning
                                : ColorsApp.info,
                  ),
                ),
              )
          ],
        ),
      ),
      backgroundColor: Get.theme.colorScheme.secondaryContainer,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.all(10),
      duration: const Duration(seconds: 3),
    ),
  );
}

Future<DateTime?> showPickDateTime({
  DateTime? lastDate,
  DateTime? firstDate,
  DateTime? initialDate,
  List<int>? days,
}) {
  // dias bloqueado
  // List<int> days = [2, 5, 7];
  // pick date and time
  return showDatePicker(
    // bloquear dias del array
    selectableDayPredicate: days == null
        ? null
        : (DateTime day) {
            return days.contains(day.weekday);
          },
    context: Get.context!,
    initialDate: initialDate ?? DateTime.now(),
    firstDate: firstDate ?? DateTime.now(),
    // currentDate: initialDate ?? DateTime.now(),
    lastDate: lastDate ?? DateTime.now().add(const Duration(days: 365)),
    // firstDate: DateTime(2000),
    // lastDate: DateTime(2050),
    locale: const Locale('es', 'ES'),
  );
}

Future<TimeOfDay?> pickTime() {
  return showTimePicker(
    context: Get.context!,
    initialTime: TimeOfDay.now(),
    helpText: "Selecciona la hora",
    cancelText: "Cancelar",
    confirmText: "Aceptar",
    hourLabelText: "Hora",
    minuteLabelText: "Minutos",
  );
}

void showSelectDateTime({
  required String text,
  bool showSubtitle = true,
  required DateTime? fecha,
  TimeOfDay? time,
  required Function(DateTime? date, TimeOfDay? time) callback,
}) {
  final dateTime = {
    "date": fecha,
    "time": time,
  }.obs;
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      contentPadding: const EdgeInsets.all(20),
      actionsPadding: const EdgeInsets.only(bottom: 10, right: 20),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showSubtitle) ...[
            const Text(
              "Establece la fecha para enviar la actividad a los estudiantes",
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
          ],
          Wrap(
            // alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 5,
            runSpacing: 5,
            // alignment: WrapAlignment.center,
            children: [
              InkWell(
                onTap: () async {
                  dateTime["date"] = await showPickDateTime();
                  dateTime.refresh();
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Get.theme.colorScheme.onInverseSurface,
                  ),
                  // height: 45,
                  // width: 150,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  // alignment: Alignment.center,
                  child: Obx(
                    () => Text(
                      // format = 14 oct 2023
                      dateTime["date"] == null
                          ? "Fecha"
                          : DateFormat('dd MMM yyyy', "es_ES").format(
                              (dateTime["date"] as DateTime),
                            ),
                      style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () async {
                  dateTime["time"] = await pickTime();
                  dateTime.refresh();
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Get.theme.colorScheme.onInverseSurface,
                  ),
                  // height: 45,
                  // width: 150,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  // alignment: Alignment.center,

                  child: Obx(
                    () => Text(
                      // format = 23:45
                      // cast() .format(Get.context!),
                      dateTime["time"] == null ? "Hora" : (dateTime["time"] as TimeOfDay).format(Get.context!),
                      style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
                      // textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  // callbackNoProgramar();
                  dateTime["date"] = null;
                  dateTime["time"] = null;
                },
                child: const Icon(Icons.close),
              )
            ],
          ),
        ],
      ),
      actions: [
        const ButtonAlertCancelWidget(),
        const SizedBox(width: 5),
        ButtonAlertWidget(
          onPressed: () {
            // if (dateTime["date"] != null && dateTime["time"] != null) {
            callback(dateTime["date"] as DateTime?, dateTime["time"] as TimeOfDay?);
            // Get.back();
            // }

            Get.back();
            // }
          },
        )
      ],
    ),
  );
}

Future<bool?> confirmAlert({required String text, String? subText, Color? colorBtnConfirm, String? textBtnConfirm}) {
  return Get.dialog<bool?>(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      // contentPadding: const EdgeInsets.all(30),
      // titlePadding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      content:
          subText != null ? Text(subText, style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 14)) : null,
      actions: [
        const ButtonAlertCancelWidget(),
        ButtonAlertWidget(
            onPressed: () {
              Get.back(result: true);
            },
            colorBtnConfirm: colorBtnConfirm,
            textBtnConfirm: textBtnConfirm),
      ],
      actionsPadding: const EdgeInsets.only(bottom: 10, right: 20),
    ),
  );
}

void showModalHorario({required Horario h, required Hora hora}) {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      contentPadding: const EdgeInsets.all(30),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Clase:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(h.nombre?.capitalize ?? "sin nombre", style: const TextStyle(fontWeight: FontWeight.normal)),
          const SizedBox(height: 10),
          const Text("Docentes:", style: TextStyle(fontWeight: FontWeight.bold)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: h.docentes!.isEmpty
                ? [const Text("No tiene docentes asignados")]
                : h.docentes!.map((e) => Text(e.docente ?? "Desconocido")).toList(),
            // children: [
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            //   Text("sin nombre"),
            // ],
          ),
          const SizedBox(height: 10),
          const Text("Tipo:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(h.tipo ?? "sin nombre", style: const TextStyle(fontWeight: FontWeight.normal)),
          const SizedBox(height: 10),
          const Text("Hora inicio:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(hora.horaInicio ?? "sin nombre", style: const TextStyle(fontWeight: FontWeight.normal)),
          const SizedBox(height: 10),
          const Text("Hora fin:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(hora.horaFin ?? "sin nombre", style: const TextStyle(fontWeight: FontWeight.normal)),
          const SizedBox(height: 10),
          // observacion
          const Text("Observación:", style: TextStyle(fontWeight: FontWeight.bold)),
          HtmlWidget(
            hora.observacion ?? "No tiene observación",
            textStyle: const TextStyle(fontWeight: FontWeight.normal),
          ),
          const SizedBox(height: 20),
          MyButtonWidget(
            onPressed: () {
              Get.back();
            },
            fontSize: 14,
            text: "Entendido",
          )
        ],
      ),
    ),
  );
}
