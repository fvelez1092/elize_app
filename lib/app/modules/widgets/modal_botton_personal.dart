import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-activity/controllers/personal_activity_controller.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/controllers/personal_subject_dashboard_controller.dart';
import 'package:elize/app/modules/personal/widgets/container_detail_activity_widget.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
// import 'package:get/get.dart';

modalBottomPartials(
  context, {
  required List<Parcial> partials,
}) {
  // var length = 10;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SizedBox(
          // height: Get.size.height * 0.75,
          height: Get.height * 0.55,
          // padding: const EdgeInsets.only(
          //   top: 20,
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...topModal(title: "Parciales", subtitle: "Selecciona un parcial"),
              const SizedBox(
                height: 15,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: ListView.builder(
                      itemCount: partials.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            var homecontroller = Get.find<HomePersonalController>();
                            homecontroller.changePartial(partials[index]);
                            Get.back();
                          },
                          child: CardRepresentateWidget(
                            names: " ${partials[index].nombre} - ${partials[index].modalidadDetalle}",
                            isSelected: Get.find<HomePersonalController>().partialSelectedOther!.idParcial ==
                                partials[index].idParcial,
                          ),
                        );
                      }),
                ),
              )
            ],
          ),
        );
      });
}

modalBottomSelectItems(context, {required List<Map> list, required String title}) {
  var length = list.length;
  // var length = 10;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return Container(
          // height: Get.size.height * 0.75,
          height: ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
              ? MediaQuery.of(context).size.height * 0.65
              : (length * 75) + 150,
          padding: const EdgeInsets.only(
            top: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Color(0xff494949)),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 20,
                      ),
                      color: Get.theme.colorScheme.onPrimary,
                    ),
                  ],
                ),
              ),
              Divider(
                color: Get.theme.colorScheme.onPrimary,
                thickness: 1,
                height: 1,
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: Text(
                  "Seleccione un ${GlobalMemory.to.isPersonal ? "periodo" : "estudiante"}",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  child: ListView.builder(
                      itemCount: length,
                      itemBuilder: (context, index) {
                        return RowCheckWidget(
                            value: list[index]["selected"], child: Text(list[index]["name"] as String));
                      }),
                ),
              )
            ],
          ),
        );
      });
}

modalBottomActions(
  context,
  Activity activity,
) {
  // var length = 10;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SizedBox(
          height: Get.height * 0.35,
          // height: ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
          //     ? MediaQuery.of(context).size.height * 0.65
          //     : (length * 75) + 150,
          // padding: const EdgeInsets.only(
          //   top: 20,
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Opciones",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            )),
                        const SizedBox(
                          height: 5,
                        ),
                        Text("Modifica o califica la actividad seleccionada",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Get.theme.colorScheme.onPrimary,
                            ))
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: ColorsApp.lineDrawer,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.black,
                          // menos ancho
                          size: 18,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const Divider(
                color: ColorsApp.lineDrawer,
                thickness: 2,
                height: 2,
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Get.back();
                            modalShowActivity(context, activity);
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.remove_red_eye_outlined),
                                SizedBox(
                                  width: 15,
                                ),
                                Text("Ver actividad"),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => {
                            Get.back(),
                            Get.toNamed(
                              Routes.PERSONAL_QUALIFICATION,
                              arguments: {
                                "idactividad": activity.id,
                                "idclase": activity.idclase,
                                "idparcial": activity.idparcial,
                              },
                            )
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.event_available),
                                SizedBox(
                                  width: 15,
                                ),
                                Text("Calificar actividad"),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Get.back();
                            Get.toNamed(Routes.createActivitie, arguments: activity);
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.edit_outlined),
                                SizedBox(
                                  width: 15,
                                ),
                                Text("Editar actividad"),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            Get.back();
                            var confirm = await confirmAlert(
                              text: "¿Está seguro de eliminar esta actividad?",
                            );
                            if (confirm ?? false) {
                              Get.find<PersonalActivityController>().deleteActivity(activity.id!);
                            }
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.delete_outline),
                                SizedBox(
                                  width: 15,
                                ),
                                Text("Eliminar actividad"),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
              )
            ],
          ),
        );
      });
}

modalShowActivity(context, Activity activity) {
  late Parcial partialSelected;
  if (Get.isRegistered<PersonalSubjectDashboardController>()) {
    partialSelected = Get.find<PersonalSubjectDashboardController>().partialSelected;
  } else {
    partialSelected = Get.find<HomePersonalController>().partialSelected!;
  }
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SizedBox(
          height: Get.height * 0.70,
          child: Column(children: [
            ...topModal(
              title: "Detalle de la actividad",
              centerTitleHeight: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 25, left: 25, top: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity.clase ?? "sin clase",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 12 : 15,
                              fontWeight: FontWeight.w800,
                              color: Get.theme.colorScheme.primary),
                        ),
                        SizedBox(height: Get.height < 750 ? 4 : 7),
                        Text(
                          activity.docente ?? "sin docente",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.w600,
                              color: Get.theme.colorScheme.primaryContainer),
                        ),
                        SizedBox(height: Get.height < 750 ? 4 : 7),
                        Text(
                          activity.curso ?? "in curso paralelo",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.normal,
                              color: Get.theme.colorScheme.onSecondary),
                        ),
                        SizedBox(height: Get.height < 750 ? 4 : 7),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ContainerTag(
                              color: Get.theme.colorScheme.onSecondaryContainer,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              child: Text(
                                //  concatenar nombre y modalidad detalle de partialSelected
                                "${partialSelected.modalidadDetalle} - ${partialSelected.nombre}",
                                style: const TextStyle(
                                  // color: Get.theme.colorScheme.onPrimary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            // const SizedBox(
                            //   width: 10,
                            // ),
                            if (partialSelected.enCurso ?? false)
                              ContainerTag(
                                color: Get.theme.colorScheme.onPrimaryContainer,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                child: Text(
                                  "En curso",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.surface,
                                    fontSize: 10,
                                    // fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Get.height < 750 ? 12 : 15),
                  Divider(
                    color: Get.theme.colorScheme.background,
                    thickness: 3,
                    height: 3,
                  ),
                  SizedBox(height: Get.height < 750 ? 12 : 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 25, left: 25, bottom: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              // padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                  color:
                                      // CONVERT '#696554' TO COLOR
                                      Color(
                                    int.parse(
                                          activity.color?.replaceAll('#', '') ?? "696554",
                                          radix: 16,
                                        ) +
                                        0xFF000000,
                                  ),
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            SizedBox(width: Get.height < 750 ? 5 : 8),
                            Expanded(
                              child: Text(
                                activity.parametroCalificacion ?? "sin parametro",
                                style: TextStyle(
                                    fontSize: Get.height < 750 ? 12 : 14,
                                    fontWeight: FontWeight.w700,
                                    color: Get.theme.colorScheme.primaryContainer),
                                // maxLines: 1,
                                // overflow: TextOverflow.fade,
                                // softWrap: false,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: Get.height < 750 ? 12 : 15),
                        ContainerDetailActivityWidget(activity: activity),
                      ],
                    ),
                  ),
                ]),
              ),
            ),
          ]),
        );
      });
}

modalBottomSubjects(
  context,
  List<Clase> subjects,
) {
  // var length = 10;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SizedBox(
          height: Get.height * 0.4,
          // height: ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
          //     ? MediaQuery.of(context).size.height * 0.65
          //     : (length * 75) + 150,
          // padding: const EdgeInsets.only(
          //   top: 20,
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...topModal(title: "Asignaturas", subtitle: "Selecciona una asignatura para continuar"),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: subjects.map((e) {
                          return InkWell(
                            onTap: () => {Get.back(), Get.toNamed(Routes.personalSubjectDashboard, arguments: e)},
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                              child: Text(e.asignatura ?? ""),
                            ),
                          );
                        }).toList(),
                      ),
                    )),
              )
            ],
          ),
        );
      });
}

modalFilesOrComent(
  context,
  Estudiante student,
) {
  TextEditingController observationController = TextEditingController(
    text: student.observacion ?? "",
  );
  // var length = 10;
  Get.dialog(AlertDialog(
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
            subtitle: "De: ${student.estudiante} asdasdasdasdas aadsasda",
            paddingZero: true,
            divider: false,
          ),
        ),
      ),
      contentPadding: const EdgeInsets.all(0),
      content: SizedBox(
        // color: ColorsApp.red,
        height: Get.height * 0.35,
        // height: ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
        //     ? MediaQuery.of(context).size.height * 0.65
        //     : (length * 75) + 150,
        // padding: const EdgeInsets.only(
        //   top: 20,
        // ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: Get.height < 750 ? 7 : 10),
            const Divider(
              color: ColorsApp.lineDrawer,
              thickness: 2,
              height: 2,
            ),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (student.comentario != null) SizedBox(height: Get.height < 750 ? 5 : 7),
                        if (student.comentario != null)
                          const Text("Comentario:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                        if (student.comentario != null) SizedBox(height: Get.height < 750 ? 2 : 4),
                        if (student.comentario != null)
                          Text(student.comentario ?? "", style: const TextStyle(fontSize: 13)),
                        if (student.archivos!.isNotEmpty) SizedBox(height: Get.height < 750 ? 5 : 7),
                        if (student.archivos!.isNotEmpty)
                          const Text("Archivos:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                        SizedBox(height: Get.height < 750 ? 2 : 4),
                        ...student.archivos!.map((e) {
                          return FileHtmlWidget(
                              urlFile: e.path,
                              name: e.nombre,
                              margin: const EdgeInsets.symmetric(
                                vertical: 5.0,
                              ));
                        }).toList(),
                      ],
                    ),
                  )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: InputWidget(
                hintText: "escriba una observacion para el esrtudiante",
                maxLines: 2,
                controller: observationController,
                onChangeF: (value) {
                  student.observacion = value;
                },
                onSubmitted: (value) {},
                next: false,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      )));
}

modalQualificationAllStudents(
  context, {
  required Function(String, String) onTapSave,
  required int decimal,
  required String note,
  required String observation,
  required double maxNote,
}) {
  TextEditingController observationController = TextEditingController(
    text: observation,
  );
  TextEditingController notesController = TextEditingController(
    text: note,
  );
  // var length = 10;
  Get.dialog(AlertDialog(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(10),
      ),
    ),
    title: const SizedBox(
        // color: Colors.blue.shade100,
        width: double.infinity,
        child: Text("Agregar calificaion rápida",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Color(0xff494949),
            ))),
    // contentPadding: const EdgeInsets.all(0),
    content: SizedBox(
      width: Get.width * 0.4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InputWidget(
            hintText: "Agrega calificación",
            maxLines: 1,
            controller: notesController,
            next: false,
            inputsFormaters: [
              // ignore: pre1r_interpolation_to_compose_strings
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
            },
            typeKeyboard: TextInputType.number,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          InputWidget(
            hintText: "Agrega observacion",
            maxLines: 2,
            controller: observationController,
            next: false,
          ),
          const SizedBox(height: 10),
        ],
      ),
    ),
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
          if (notesController.text.isEmpty) {
            showSnackBar("debes agregar una calificación", type: TypeSnackBar.warning);
            return;
          }
          onTapSave(notesController.text, observationController.text);
          Get.back();
        },
        style: TextButton.styleFrom(
          backgroundColor: Get.theme.colorScheme.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: Text(
            "Agregar",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Get.theme.colorScheme.surface,
            ),
          ),
        ),
      ),
    ],
  ));
}

List<Widget> topModal(
    {required String title,
    String? subtitle,
    bool paddingZero = false,
    bool divider = true,
    bool centerTitleHeight = false}) {
  return [
    Container(
      // color: ColorsApp.lineDrawer,
      padding: paddingZero
          ? const EdgeInsets.symmetric(vertical: 0, horizontal: 0)
          : const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: centerTitleHeight ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    )),
                if (subtitle != null)
                  const SizedBox(
                    height: 5,
                  ),
                if (subtitle != null)
                  Text(subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Get.theme.colorScheme.onPrimary,
                      ))
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: ColorsApp.lineDrawer,
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Icon(
                Icons.close,
                color: Colors.black,
                // menos ancho
                size: 18,
              ),
            ),
          )
        ],
      ),
    ),
    if (divider)
      const Divider(
        color: ColorsApp.lineDrawer,
        thickness: 2,
        height: 2,
      ),
  ];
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
