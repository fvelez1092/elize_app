import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/personal/personal-attendance/widgets/student_row_attendance_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/alerts_personal.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_attendance_controller.dart';

class PersonalAttendanceView extends GetView<PersonalAttendanceController> {
  const PersonalAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return PopScope(
      canPop: false,
      onPopInvoked: (value) async {
        controller.removeOverlay();
        if (value) return;
        bool canPop = false;
        if (controller.isLoading.value) {
          canPop = false;
        } else {
          var studentsChangedNote = controller.studentsEditAttendance();
          if (!studentsChangedNote.isNotEmpty) {
            canPop = true;
          } else {
            var response = await confirmAlert(
                text:
                    "Tiene estudiantes con notas modificadas, ¿Desea salir sin guardar?",
                colorBtnConfirm: Get.theme.colorScheme.primary);

            canPop = response ?? false;
          }
        }
        canPop ? Get.back() : null;
      },
      child: GestureDetector(
        onTap: controller.removeOverlay,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                if (controller.isLoading.value) return;
                await controller.getAttendanceDaily();
              },
              child: Column(
                children: [
                  MyAppBarWidget(
                    text: "Gestionar asistencias",
                    onPressedBack: () async {
                      // if (controller.isLoading.value) return;
                      controller.removeOverlay();
                      var studentsChangedNote =
                          controller.studentsEditAttendance();
                      if (studentsChangedNote.isNotEmpty) {
                        var response = await confirmAlert(
                            text:
                                "Tiene asistencias modificadas, ¿Desea salir sin guardar?",
                            colorBtnConfirm: Get.theme.colorScheme.primary);
                        if (response ?? false) {
                          Get.back();
                        }
                      } else {
                        Get.back();
                      }
                    },
                    actions: [
                      Obx(
                        () => controller.showSaveAttendance
                            ? InkWell(
                                onTap: () async {
                                  if (controller.isLoading.value) return;
                                  controller.removeOverlay();

                                  var response = await confirmAlert(
                                    text:
                                        "¿Estás seguro de guardar las asistencias?",
                                    colorBtnConfirm:
                                        Get.theme.colorScheme.primary,
                                    textBtnConfirm: "Guardar",
                                  );
                                  if (response == true) {
                                    // controller.createActivitie();
                                    controller.saveAttendance();
                                  }
                                },
                                child: Container(
                                    margin: const EdgeInsets.only(right: 5),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Get.theme.colorScheme.surface,
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: const Icon(Icons.save_outlined)),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Obx(() => controller.showSaveAttendance
                          ? PopupMenuButton(
                              onOpened: () => controller.removeOverlay(),
                              icon: const Icon(Icons.more_vert),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                    value: 1,
                                    child: const Text("Modificar asistencia"),
                                    onTap: () async => {
                                          if (FocusScope.of(context).hasFocus)
                                            FocusScope.of(context).unfocus(),
                                          editAttendance(
                                            context,
                                            observation: controller
                                                .textObservationController.text,
                                            state: controller.state.value,
                                            onTapSave: () => controller
                                                .saveAttendance(edit: true),
                                            controllerToEdit: controller
                                                .textObservationController,
                                            stateToEdit: controller.state,
                                            attendanceSelected:
                                                controller.attendanceSelected,
                                            attendance:
                                                controller.attendanceVisible,
                                            studentsAtendance:
                                                controller.studentsAtendance,
                                          )
                                        }),
                                PopupMenuItem(
                                    value: 2,
                                    child: const Text("Eliminar asistencia"),
                                    onTap: () async => {
                                          // await 0.3.delay(),
                                          // si tengo un foco de teclado cerrarlo
                                          // si el widget esta montado
                                          if (FocusScope.of(context).hasFocus)
                                            FocusScope.of(context).unfocus(),
                                          // Get.back(),
                                          // showModal("title", "message"),
                                          confirmAlert(
                                                  text:
                                                      "¿Estás seguro de eliminar las asistencias?",
                                                  colorBtnConfirm: Get
                                                      .theme.colorScheme.error,
                                                  textBtnConfirm: "Eliminar")
                                              .then((value) {
                                            if (value == true) {
                                              controller.saveAttendance(
                                                  deleteA: true);
                                            }
                                          }),
                                        }),
                              ],
                            )
                          : const SizedBox.shrink())
                    ],
                    showChangeRepresentative: false,
                  ),

                  // SizedBox(
                  //   height: Get.height < 750 ? 7 : 10,
                  // ),
                  if (!controller.inSubject) pickCurse(),
                  pickDate(context),

                  SizedBox(
                    height: Get.height < 750 ? 10 : 14,
                  ),
                  pickHour(),
                  SizedBox(
                    height: Get.height < 750 ? 10 : 14,
                  ),
                  showTags(),
                  SizedBox(
                    height: Get.height < 750 ? 10 : 14,
                  ),
                  Expanded(child: students()),
                  SizedBox(
                    height: Get.height < 750 ? 7 : 10,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Padding showTags() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: controller.attendance
                  .map((e) => Container(
                        margin: const EdgeInsets.only(right: 5),
                        child: ContainerTag(
                          borderRadius: BorderRadius.circular(5),
                          color: Get.theme.colorScheme.surface,
                          child: Text(e["name"],
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                        e["color"]?.replaceAll('#', '') ??
                                            '696554',
                                        radix: 16,
                                      ) +
                                      0xFF000000,
                                ),
                              )),
                        ),
                      ))
                  .toList()),
        ),
      ),
    );
  }

  Container pickCurse() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      child: Column(
        children: [
          MyDropDownFilledWidget(
            color: Get.theme.colorScheme.surface,
            selected: controller.curseParaleloSelected,
            list: controller.curseParalelo,
            haveMargin: false,
            onChanged: controller.onChangeCurseParalelo,
          ),
          SizedBox(height: Get.height < 750 ? 6 : 8),
          MyDropDownFilledWidget(
              color: Get.theme.colorScheme.surface,
              selected: controller.subjectSelected,
              onChanged: controller.onchangeSubject,
              list: controller.subjects,
              haveMargin: false),
          SizedBox(height: Get.height < 750 ? 6 : 8),
          MyDropDownFilledWidget(
              color: Get.theme.colorScheme.surface,
              selected: controller.modalityPartialSelected,
              list: controller.modalityPartial,
              onChanged: controller.onchangeSubject,
              haveMargin: false),
          SizedBox(height: Get.height < 750 ? 6 : 8),
        ],
      ),
    );
  }

  Widget pickHour() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      width: double.infinity,
      child: MyDropDownFilledWidget(
          color: Get.theme.colorScheme.surface,
          selected: controller.horasSelected,
          list: controller.horas,
          haveMargin: false,
          onChanged: controller.onChangeHour,
          textLoading: "horarios"),
    );
  }

  Widget pickDate(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(
          horizontal: GlobalMemory.to.padding.left,
        ),
        width: double.infinity,
        child: Flex(direction: Axis.horizontal, children: [
          Flexible(
            flex: 6,
            child: Obx(
              () => EnableWidget(
                absorber: controller.isLoading.value || controller.days.isEmpty,
                child: ItemSplashWidget(
                  onTap: () async {
                    controller.removeOverlay();
                    var response = await showPickDateTime(
                      lastDate: controller.dateFinal,
                      firstDate: controller.dateInitial,
                      days: controller.days.isEmpty
                          ? null
                          : controller.days.map((e) => e.numeroDia!).toList(),
                      initialDate: controller.dateSelected.value,
                    );
                    if (response != null) {
                      controller.dateSelected.value = response;
                      controller.changeDay(response);
                      controller.getAttendanceDaily();
                    }
                  },
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(borderRadius),
                  ),
                  child: Container(
                    // margin: EdgeInsets.only(
                    //   right: GlobalMemory.to.padding.left,
                    //   left: GlobalMemory.to.padding.left,
                    // ),
                    padding: EdgeInsets.symmetric(
                      horizontal: GlobalMemory.to.padding.left,
                      vertical: GlobalMemory.to.padding.left,
                    ),
                    // decoration: BoxDecoration(
                    //   color: Get.theme.colorScheme.surface,
                    //   borderRadius: BorderRadius.circular(borderRadius),
                    // ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          color: Get.theme.colorScheme.onSurface,
                          size: Get.height < 750 ? 17 : 20,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Obx(
                            () => Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              formatDate(
                                  date: controller.dateSelected.value,
                                  showTime: false),
                              style: TextStyle(
                                color: Get.theme.colorScheme.onSurface,
                                fontSize: Get.height < 750 ? 10 : 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        // const SizedBox(width: 5),
                        Icon(
                          Icons.arrow_drop_down,
                          color: Get.theme.colorScheme.onSurface,
                          size: Get.height < 750 ? 18 : 22,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ]));
  }

  Container students() {
    return Container(
      // width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      padding: EdgeInsets.symmetric(
          horizontal: GlobalMemory.to.padding.left,
          vertical: GlobalMemory.to.padding.left),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Obx(
        () => controller.createAssistence
            ?
            // boton para crear una dia de asisrtencia
            SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        text:
                            "No hay asistencias registradas en este día. Si deseas registrar asistencias para el día seleccionado, por favor llena la información de abajo y dale clic al botón ",
                        style: TextStyle(
                            color: Get.theme.colorScheme.onSurface,
                            fontSize: Get.height < 750 ? 12 : 14),
                        children: [
                          TextSpan(
                            text: "Crear asistencia",
                            style: TextStyle(
                                color: Get.theme.colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                                fontSize: Get.height < 750 ? 12 : 14),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    MyDropDownFilledWidget(
                      height: 50,
                      selected: controller.attendanceSelected,
                      list: controller.attendanceVisible,
                      // color: Get.theme.colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      onTap: controller.removeOverlay,
                      textLoading: "Filtros",
                      // haveMargin: false,
                      // height: 20,
                    ),
                    const SizedBox(height: 10),
                    InputWidget(
                        hintText: "Observación",
                        controller: controller.textObservationController),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text("Estado:",
                            style: TextStyle(
                                color: Get.theme.colorScheme.onSurface)),
                        Obx(() => Switch(
                            value: controller.state.value,
                            onChanged: (value) {
                              controller.state.value = value;
                            })),
                      ],
                    ),
                    const SizedBox(height: 10),
                    MyButtonWidget(
                      text: "Crear asistencia",
                      onPressed: () {
                        // newAttendanceModal(context);
                        // editAttendance(
                        //   observation: controller.textObservationController.text,
                        //   state: controller.state.value,
                        //   onTapSave: () => controller.saveAttendance(edit: true),
                        //   controllerToEdit: controller.textObservationController,
                        //   stateToEdit: controller.state,
                        // );
                        controller.createAttendance(
                            observation:
                                controller.textObservationController.text,
                            state: controller.state.value);
                      },
                    ),
                  ],
                ),
              )
            : ListView.builder(
                itemCount: controller.isLoading.value
                    ? 10
                    : (controller.days.isEmpty ? 1 : controller.students.length)
                //  + 1
                ,
                itemBuilder: (context, index) {
                  return
                      // index == 0
                      //     ? topAllStudents(context)
                      // :
                      controller.days.isEmpty && !controller.isLoading.value
                          ? const DontDataWidget(
                              svgDir: "assets/svgs/ballot-paper 1.svg",
                              textTitle: "No tienes horarios disponibles",
                            )
                          : StudentRowAttendanceWidget(
                              onTap: (RenderBox? renderBox) => _showOverlay(
                                  context, renderBox,
                                  indexStudent: index),
                              isloading: controller.isLoading,
                              student: controller.isLoading.value
                                  ? null
                                  : controller.studentsAtendance[index
                                      //  - 1
                                      ],
                              color: controller.isLoading.value
                                  ? null
                                  : Color(
                                      int.parse(
                                            controller.attendance
                                                    .firstWhere((p0) =>
                                                        controller
                                                            .studentsAtendance[
                                                                index]
                                                            .idtipoAsistenciaSelected ==
                                                        p0["id"])["color"]
                                                    ?.replaceAll('#', '') ??
                                                '696554',
                                            radix: 16,
                                          ) +
                                          0xFF000000,
                                    ),
                              attendance: controller.isLoading.value
                                  ? null
                                  : controller.estudiantesChecked[index
                                      // - 1
                                      ],
                            );
                },
              ),
      ),
    );
  }

  void _showOverlay(BuildContext context, RenderBox? renderBox,
      {required int indexStudent}) {
    // si ya exiuste uno lo removemos
    controller.removeOverlay();
    controller.overlayEntry =
        _createOverlayEntry(context, renderBox, indexStudent: indexStudent);
    Overlay.of(context).insert(controller.overlayEntry!);
  }

  OverlayEntry _createOverlayEntry(BuildContext context, RenderBox? renderBox,
      {required int indexStudent}) {
    final position = renderBox?.localToGlobal(Offset.zero);
    final size = renderBox?.size;
    double overlayTop;
    double overlayHeight = (controller.attendanceVisible.length * 50.0 + 10.0);
    final screenHeight = MediaQuery.of(context).size.height;
    if (position != null && size != null) {
      if (position.dy + size.height + overlayHeight > screenHeight) {
        // Si el overlay se sale de la pantalla, lo mostramos encima del widget
        overlayTop = position.dy - overlayHeight;
      } else {
        // Si no, lo mostramos debajo del widget
        overlayTop = position.dy + size.height;
      }
    } else {
      overlayTop = screenHeight / 2;
    }
    return OverlayEntry(
      builder: (context) => Positioned(
        top: overlayTop,
        left: (position?.dx ?? 50) - 120,
        child: Material(
          color: Colors.transparent,
          child: Card(
            elevation: 10,
            shadowColor: Get.theme.colorScheme.onInverseSurface,
            color: Get.theme.colorScheme.onInverseSurface,
            child: Container(
              // alignment: Alignment.topCenter,
              // width: 100,
              // color: Colors.red,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Column(
                // mainAxisSize: MainAxisSize.min,
                // mainAxisAlignment: MainAxisAlignment.start,
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Aquí puedes poner las opciones que quieras

                  for (var i = 0; i < controller.attendanceVisible.length; i++)
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          Get.theme.colorScheme.surface,
                        ),
                      ),
                      child: Text(controller.attendanceVisible[i]["name"],
                          style: TextStyle(
                            color: Color(
                              int.parse(
                                    controller.attendanceVisible[i]["color"]
                                            ?.replaceAll('#', '') ??
                                        '696554',
                                    radix: 16,
                                  ) +
                                  0xFF000000,
                            ),
                          )),
                      onPressed: () {
                        controller.studentsAtendance[indexStudent]
                                .idtipoAsistenciaSelected =
                            controller.attendanceVisible[i]["id"];

                        controller.studentsAtendance.refresh();
                        controller.overlayEntry?.remove();
                        controller.overlayEntry = null;
                      },
                    ),
                  // InkWell(
                  //   onTap: () {
                  //     controller.estudiantesChecked[0].value = i == 0;
                  //     controller.overlayEntry?.remove();
                  //     controller.overlayEntry = null;
                  //   },
                  //   child: Container(
                  //     // padding: const EdgeInsets.symmetric(vertical: 10),
                  //     child: Text(controller.attendance[i]),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
