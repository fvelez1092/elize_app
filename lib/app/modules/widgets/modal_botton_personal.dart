import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-activity/controllers/personal_activity_controller.dart';
import 'package:elize/app/modules/personal/personal-resource/controllers/personal_resource_controller.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/controllers/personal_subject_dashboard_controller.dart';
import 'package:elize/app/modules/personal/widgets/container_detail_activity_widget.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:get/get.dart';

modalBottomPartials(
  context, {
  required List<Parcial>? partials,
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
                      itemCount: partials?.length ?? 0,
                      itemBuilder: (context, index) {
                        if (partials == null) return const SizedBox();
                        return GestureDetector(
                          onTap: () {
                            var homecontroller = Get.find<HomePersonalController>();
                            homecontroller.changePartial(partials[index]);
                            Get.back();
                          },
                          child: CardRepresentateWidget(
                            names: "${partials[index].modalidadDetalle} - ${partials[index].nombre}",
                            isSelected: Get.find<HomePersonalController>().partialSelectedOther?.idParcial ==
                                partials[index].idParcial,
                            isPartials: true,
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

      isScrollControlled: false, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      itemTap(context,
                          text: "Ver actividad",
                          icon: Icons.remove_red_eye_outlined,
                          onTap: () => modalShowActivity(context, activity)),
                      itemTap(context,
                          text: "Calificar actividad",
                          icon: Icons.event_available,
                          onTap: () => Get.toNamed(Routes.personalQualification, arguments: {
                                "idactividad": activity.id,
                                "idclase": activity.idclase,
                                "idparcial": activity.idparcial,
                                "idcursoparalelo": activity.idcursoparalelo,
                                "isCuantitative": activity.modoCalificacion == "CUANTITATIVO",
                                "activa": activity.isActive,
                                "entrego": activity.entregado,
                              })),
                      itemTap(context, text: "Editar actividad", icon: Icons.edit_outlined, onTap: () {
                        Get.toNamed(Routes.personalCreateActivitie, arguments: activity);
                      }),
                      if (Get.isRegistered<PersonalActivityController>())
                        itemTap(context, text: "Eliminar actividad", icon: Icons.delete_outline, onTap: () async {
                          var confirm = await confirmAlert(
                              colorBtnConfirm: ColorsApp.danger,
                              textBtnConfirm: "Eliminar",
                              text: "Confirmar eliminar actividad",
                              subText: "¿Deseas eliminar este registro?, Si lo haces ya no podrás recuperarlo.");
                          if (confirm ?? false) {
                            Get.find<PersonalActivityController>().deleteActivity(activity.id!);
                          }
                        }),
                    ],
                  ))
            ],
          ),
        );
      });
}

modalBottomActionsResource(
  context,
  PersonalResource resource,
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

      isScrollControlled: false, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                        Text("Modifica o elimina el recurso seleccionado",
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
              Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      itemTap(context,
                          text: "Ver Recurso",
                          icon: Icons.remove_red_eye_outlined,
                          onTap: () => modalShowResource(context, resource)),
                      itemTap(context, text: "Editar recurso", icon: Icons.edit_outlined, onTap: () {
                        Get.toNamed(Routes.personalCreateResource,
                            arguments: PersonalResource.fromJson(resource.toJson()));
                      }),
                      if (Get.isRegistered<PersonalResourceController>())
                        itemTap(context, text: "Eliminar recurso", icon: Icons.delete_outline, onTap: () async {
                          var confirm = await confirmAlert(
                            text: "¿Está seguro de eliminar este recurso?",
                          );
                          if (confirm ?? false) {
                            Get.find<PersonalResourceController>().deleteResource(resource.id!);
                          }
                        }),
                    ],
                  ))
            ],
          ),
        );
      });
}

InkWell itemTap(context, {required text, IconData? icon, required Function onTap}) {
  return InkWell(
    onTap: () {
      Get.back();
      onTap();
    },
    splashColor: Colors.transparent,
    // highlightColor: Colors.red,
    child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.transparent,
        ),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: Get.height < 750 ? 7 : 10),
        // margin: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            if (icon != null) Icon(icon, color: Get.theme.colorScheme.onPrimary),
            if (icon != null) const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                    color: Get.theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.normal,
                    fontSize: Get.height < 750 ? 13 : 16),
              ),
            ),
          ],
        )),
  );
}

modalShowActivity(context, Activity activity) {
  // late Parcial partialSelected;
  // if (Get.isRegistered<PersonalSubjectDashboardController>()) {
  //   partialSelected = Get.find<PersonalSubjectDashboardController>().partialSelected;
  // } else {
  //   partialSelected = Get.find<HomePersonalController>().partialSelected!;
  // }
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      useSafeArea: true,
      // height 50% screen
      isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SingleChildScrollView(
          // height: Get.height * 0.70,
          child: Column(children: [
            ...topModal(
              title: "Detalle de la actividad",
              centerTitleHeight: true,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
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
                              fontSize: Get.height < 750 ? 11 : 13,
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
        );
      });
}

modalShowResource(context, PersonalResource resource) {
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
              title: "Detalle del recurso",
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
                          resource.nombre ?? "sin nombre",
                          style: TextStyle(
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.w800,
                              color: Get.theme.colorScheme.primary),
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
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: subjects.map((e) {
                          return

                              // InkWell(
                              //   onTap: () => {Get.back(), Get.toNamed(Routes.personalSubjectDashboard, arguments: e)},
                              //   child: Container(
                              //     width: double.infinity,
                              //     padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                              //     child: Text(e.asignatura ?? ""),
                              //   ),
                              // );
                              itemTap(context,
                                  text: e.asignatura,
                                  onTap: () =>
                                      {Get.back(), Get.toNamed(Routes.personalSubjectDashboard, arguments: e)});
                        }).toList(),
                      ),
                    )),
              )
            ],
          ),
        );
      });
}

List<Widget> topModal(
    {required String title,
    String? subtitle,
    bool paddingZero = false,
    bool divider = true,
    // bool isModalBotton = true,
    double paddinHorizontal = 25,
    bool centerTitleHeight = false}) {
  return [
    Container(
      // color: ColorsApp.green,
      padding: paddingZero
          ? const EdgeInsets.symmetric(vertical: 0, horizontal: 0)
          : EdgeInsets.symmetric(vertical: Get.height < 750 ? 10 : 15, horizontal: paddinHorizontal),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: centerTitleHeight ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 13 : 15,
                      fontWeight: FontWeight.w600,
                    )),
                if (subtitle != null) ...[
                  const SizedBox(
                    height: 5,
                  ),
                  Text(subtitle,
                      style: TextStyle(
                        fontSize: Get.height < 750 ? 11 : 13,
                        fontWeight: FontWeight.w400,
                        color: Get.theme.colorScheme.onPrimary,
                      ))
                ]
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              height: Get.height < 750 ? 30 : 35,
              width: Get.height < 750 ? 30 : 35,
              decoration: BoxDecoration(
                color: ColorsApp.lineDrawer,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                Icons.close,
                color: Colors.black,
                // menos ancho
                size: Get.height < 750 ? 15 : 18,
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
