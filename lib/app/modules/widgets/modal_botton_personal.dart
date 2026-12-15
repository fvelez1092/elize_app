import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-activity/controllers/personal_activity_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/item_student_comunication_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/personal/personal-resource/controllers/personal_resource_controller.dart';
import 'package:elize/app/modules/personal/widgets/container_detail_Resource_widget.dart';
import 'package:elize/app/modules/personal/widgets/container_detail_activity_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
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
      useSafeArea: true,
      // height 50% screen
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SafeArea(
          child: SizedBox(
            // height: Get.size.height * 0.75,
            height: Get.height * 0.55,
            // padding: const EdgeInsets.only(
            //   top: 20,
            // ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: "Parciales",
                    subtitle: "Selecciona un parcial",
                    centerTitleHeight: true),
                const SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: ListView.builder(
                        itemCount: partials?.length ?? 0,
                        itemBuilder: (context, index) {
                          if (partials == null) return const SizedBox();
                          return GestureDetector(
                            onTap: () {
                              var homecontroller =
                                  Get.find<HomePersonalController>();
                              homecontroller.changePartial(partials[index]);
                              Get.back();
                            },
                            child: CardRepresentateWidget(
                              names:
                                  "${partials[index].modalidadDetalle} - ${partials[index].nombre}",
                              isSelected: Get.find<HomePersonalController>()
                                      .partialSelectedOther
                                      ?.idParcial ==
                                  partials[index].idParcial,
                              isPartials: true,
                              alias: partials[index].alias,
                            ),
                          );
                        }),
                  ),
                )
              ],
            ),
          ),
        );
      });
}

// modalBottomSelectItems(context, {required List<Map> list, required String title}) {
//   var length = list.length;
//   // var length = 10;
//   showModalBottomSheet(
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(20),
//         topRight: Radius.circular(20),
//       )),
//       context: context,
//       // height 50% screen
//       isScrollControlled: true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
//       builder: (builder) {
//         return Container(
//           // height: Get.size.height * 0.75,
//           height: ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
//               ? MediaQuery.of(context).size.height * 0.65
//               : (length * 75) + 150,
//           padding: const EdgeInsets.only(
//             top: 20,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Color(0xff494949)),
//                     ),
//                     IconButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       icon: const Icon(
//                         Icons.close,
//                         size: 20,
//                       ),
//                       color: Get.theme.colorScheme.onPrimary,
//                     ),
//                   ],
//                 ),
//               ),
//               Divider(
//                 color: Get.theme.colorScheme.onPrimary,
//                 thickness: 1,
//                 height: 1,
//               ),
//               const SizedBox(
//                 height: 10,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
//                 child: Text(
//                   "Seleccione un ${GlobalMemory.to.isPersonal ? "periodo" : "estudiante"}",
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: Theme.of(context).colorScheme.primary,
//                   ),
//                   textAlign: TextAlign.start,
//                 ),
//               ),
//               const SizedBox(
//                 height: 15,
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
//                   child: ListView.builder(
//                       itemCount: length,
//                       itemBuilder: (context, index) {
//                         return RowCheckWidget(
//                             value: list[index]["selected"], child: Text(list[index]["name"] as String));
//                       }),
//                 ),
//               )
//             ],
//           ),
//         );
//       });
// }
modalBottomSelectItems(context,
    {required List<Item> list,
    required String title,
    required RxInt itemSelected}) {
  final onTapItem =
      Get.find<PersonalComunicationController>().fetchOnchangeFilters;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: title, divider: true, centerTitleHeight: true),
                Obx(() => Column(
                      children: list.map((e) {
                        return InkWell(
                          onTap: () async {
                            // Determinar el nuevo valor antes de asignar
                            int newValue;
                            if (itemSelected.value == e.id) {
                              newValue = 0; // Cambiar a "Todos"
                            } else {
                              newValue = e.id!; // Seleccionar el item actual
                            }

                            // Cerrar el modal primero
                            Get.back();

                            // Luego asignar el valor y ejecutar callback
                            itemSelected.value = newValue;
                            await onTapItem();
                          },
                          splashColor: Colors.transparent,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.transparent,
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: Get.height < 700
                                    ? 5
                                    : Get.height < 750
                                        ? 7
                                        : 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    e.nombre ?? "",
                                    style: TextStyle(
                                        color: Get.theme.colorScheme.onPrimary,
                                        fontWeight: FontWeight.normal,
                                        fontSize: Get.height < 700
                                            ? 12
                                            : Get.height < 750
                                                ? 14
                                                : 16),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: AbsorbPointer(
                                    absorbing: true,
                                    child: Checkbox(
                                      value: itemSelected.value == e.id,
                                      onChanged: (value) {
                                        // No hace nada, el tap se maneja arriba
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ))
              ],
            ),
          ),
        );
      });
}

modalBottomActionsComunication(
  context, {
  required PersonalComunication comunication,
  required bool isPersonal,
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
      useSafeArea: true,
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla

      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                  title: "Opciones",
                  subtitle: "Opciones de la comunicación selecionada",
                  divider: true,
                  centerTitleHeight: true,
                ),
                Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height < 700
                          ? 5
                          : Get.height < 750
                              ? 7
                              : 10,
                    ),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        itemTap(context,
                            text: "Ver comunicación",
                            icon: Icons.remove_red_eye_outlined,
                            onTap: () => {
                                  Get.toNamed(Routes.personalComunicationDetail,
                                      arguments: {
                                        "comunication": comunication,
                                        "isPersonal": isPersonal
                                      })
                                }),
                        EnableWidget(
                          absorber: !((comunication.programado ?? false) ||
                              (comunication.borrador ?? false)),
                          child: itemTap(context,
                              text: "Modificar comunicación",
                              icon: Icons.edit_outlined, onTap: () {
                            Get.toNamed(Routes.personalComunicationDetail,
                                arguments: comunication);
                          }),
                        ),
                        if (Get.isRegistered<PersonalComunicationController>())
                          EnableWidget(
                            absorber: !isPersonal &&
                                !((comunication.programado ?? false) ||
                                    (comunication.borrador ?? false)),
                            child: itemTap(context,
                                text: "Eliminar comunicación",
                                icon: Icons.delete_outline, onTap: () async {
                              var confirm = await confirmAlert(
                                  colorBtnConfirm: ColorsApp.danger,
                                  textBtnConfirm: "Eliminar",
                                  text: "Confirmar eliminar comunicación",
                                  subText:
                                      "¿Deseas eliminar este registro?, Si lo haces ya no podrás recuperarlo.");
                              if (confirm ?? false) {
                                Get.find<PersonalComunicationController>()
                                    .deleteComunication(
                                        id: comunication.idEncabezado!);
                              }
                            }),
                          ),
                      ],
                    ))
              ],
            ),
          ),
        );
      });
}

modalBottomViewStudents(
  context, {
  required List<ComunicacionesDetalle> students,
  required Widget info,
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
      useSafeArea: true,
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla

      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ...topModal(
                  title: "Personas de la comunicación",
                  // subtitle: "Modifica o elimina la actividad seleccionada",
                  divider: true,
                  centerTitleHeight: true,
                ),
                SizedBox(
                  height: Get.height < 700
                      ? 5
                      : Get.height < 750
                          ? 7
                          : 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      // vertical: Get.height < 700
                      //     ? 5
                      //     : Get.height < 750
                      //         ? 7
                      //         : 10,
                      horizontal: 20),
                  child: info,
                ),
                Padding(
                    // color: Colors.red.shade100,
                    padding: const EdgeInsets.symmetric(
                        // vertical: Get.height < 700
                        //     ? 5
                        //     : Get.height < 750
                        //         ? 7
                        //         : 10,
                        horizontal: 20),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        // Mostrar estudiantes si hay datos, o mensaje informativo
                        if (students.isNotEmpty)
                          ...students.map(
                              (e) => ItemStudentComunicationWidget(student: e))
                        else
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Get.theme.colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Get.theme.colorScheme.outline
                                    . withValues(alpha: 0.2),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 48,
                                  color: Get
                                      .theme.colorScheme.onSecondaryContainer,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Sin detalles de estadísticas',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Get
                                        .theme.colorScheme.onSecondaryContainer,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'No se pudieron cargar los detalles de quién ha visto este mensaje. Es posible que el backend no esté enviando esta información.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Get
                                        .theme.colorScheme.onSecondaryContainer
                                        . withValues(alpha: 0.8),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '💡 Verifica la conexión o contacta al administrador del sistema.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                    color: Get
                                        .theme.colorScheme.onSecondaryContainer
                                        . withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    )),
              ],
            ),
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

      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla

      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                  title: "Opciones",
                  subtitle: "Modifica o elimina la actividad seleccionada",
                  divider: true,
                  centerTitleHeight: true,
                ),
                Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height < 700
                          ? 5
                          : Get.height < 750
                              ? 7
                              : 10,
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
                            onTap: () => Get.toNamed(
                                    Routes.personalQualification,
                                    arguments: {
                                      "idactividad": activity.id,
                                      "idclase": activity.idclase,
                                      "idparcial": activity.idparcial,
                                      "idcursoparalelo":
                                          activity.idcursoparalelo,
                                      "isCuantitative":
                                          activity.modoCalificacion ==
                                              "CUANTITATIVO",
                                      "activa": activity.isActive,
                                      "entrego": activity.entregado,
                                    })),
                        itemTap(context,
                            text: "Modificar actividad",
                            icon: Icons.edit_outlined, onTap: () {
                          Get.toNamed(Routes.personalCreateActivitie,
                              arguments: activity);
                        }),
                        if (Get.isRegistered<PersonalActivityController>())
                          itemTap(context,
                              text: "Eliminar actividad",
                              icon: Icons.delete_outline, onTap: () async {
                            var confirm = await confirmAlert(
                                colorBtnConfirm: ColorsApp.danger,
                                textBtnConfirm: "Eliminar",
                                text: "Confirmar eliminar actividad",
                                subText:
                                    "¿Deseas eliminar este registro?, Si lo haces ya no podrás recuperarlo.");
                            if (confirm ?? false) {
                              Get.find<PersonalActivityController>()
                                  .deleteActivity(activity.id!);
                            }
                          }),
                      ],
                    ))
              ],
            ),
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

      isScrollControlled:
          false, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: "Opciones",
                    subtitle: "Modifica o elimina el recurso seleccionado",
                    divider: true,
                    centerTitleHeight: true),
                Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height < 700
                          ? 5
                          : Get.height < 750
                              ? 7
                              : 10,
                    ),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        itemTap(context,
                            text: "Ver recurso",
                            icon: Icons.remove_red_eye_outlined,
                            onTap: () => modalShowResource(context, resource)),
                        itemTap(context,
                            text: "Modificar recurso",
                            icon: Icons.edit_outlined, onTap: () {
                          Get.toNamed(Routes.personalCreateResource,
                              arguments:
                                  PersonalResource.fromJson(resource.toJson()));
                        }),
                        if (Get.isRegistered<PersonalResourceController>())
                          itemTap(context,
                              text: "Eliminar recurso",
                              icon: Icons.delete_outline, onTap: () async {
                            var confirm = await confirmAlert(
                              text: "¿Está seguro de eliminar este recurso?",
                            );
                            if (confirm ?? false) {
                              Get.find<PersonalResourceController>()
                                  .deleteResource(resource.id!);
                            }
                          }),
                      ],
                    ))
              ],
            ),
          ),
        );
      });
}

InkWell itemTap(context,
    {required text,
    IconData? icon,
    required Function onTap,
    Widget? left,
    Widget? right}) {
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
        padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: Get.height < 700
                ? 5
                : Get.height < 750
                    ? 7
                    : 10),
        // margin: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            if (left != null) ...[left, const SizedBox(width: 10)],
            if (icon != null)
              Icon(icon,
                  color: Get.theme.colorScheme.onPrimary,
                  size: Get.height < 750 ? 20 : 24),
            if (icon != null) const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                    color: Get.theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.normal,
                    fontSize: Get.height < 700
                        ? 12
                        : Get.height < 750
                            ? 14
                            : 16),
              ),
            ),
            if (right != null) ...[const SizedBox(width: 10), right]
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
      elevation: 0,
      // height 50% screen
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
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
                                    activity.color?.replaceAll('#', '') ??
                                        "696554",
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
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return SingleChildScrollView(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: "Detalle del recurso",
                    centerTitleHeight: true,
                    divider: true),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 12
                            : 15,
                  ),
                  child: ContainerDetailResourceWidget(resource: resource),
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
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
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
              ...topModal(
                  title: "Asignaturas",
                  subtitle: "Selecciona una asignatura para continuar",
                  centerTitleHeight: true),
              Expanded(
                child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height < 700
                          ? 5
                          : Get.height < 750
                              ? 7
                              : 10,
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
                              itemTap(
                            context,
                            text: e.asignatura,
                            right: (e.notasAsentadas ?? false)
                                ? ContainerTag(
                                    // color: Colors.amber,
                                    borderRadius: BorderRadius.circular(10),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 7, vertical: 3),
                                    child: Text(
                                      "Finalizado",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Get.theme.colorScheme
                                              .onPrimaryContainer),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            onTap: () {
                              if (e.notasAsentadas ?? false) {
                                return;
                              } else {
                                Get.back();
                                Get.toNamed(Routes.personalSubjectDashboard,
                                    arguments: e);
                              }
                            },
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
      // color: ColorsApp.red,
      padding: paddingZero
          ? const EdgeInsets.symmetric(vertical: 0, horizontal: 0)
          : EdgeInsets.symmetric(
              vertical: Get.height < 700
                  ? 10
                  : Get.height < 750
                      ? 12
                      : 14,
              horizontal: paddinHorizontal),
      child: Column(
        children: [
          Container(
            // color: ColorsApp.green,
            margin: const EdgeInsets.only(top: 5),
            height: 4,
            width: 50,
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.onPrimary,
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          const SizedBox(
            height: 3,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: centerTitleHeight
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(title.capitalizeFirst!,
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 14 : 16,
                          fontWeight: FontWeight.w600,
                        )),
                    if (subtitle != null) ...[
                      const SizedBox(
                        height: 5,
                      ),
                      Text(subtitle,
                          style: TextStyle(
                            fontSize: Get.height < 750 ? 12 : 14,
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
                    color: Get.theme.colorScheme.onSurface,
                    // menos ancho
                    size: Get.height < 750 ? 15 : 18,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    ),
    if (divider) ...[
      const Divider(
        color: ColorsApp.lineDrawer,
        thickness: 2,
        height: 2,
      ),
      // SizedBox(
      //   height: Get.height < 700
      //       ? 10
      //       : Get.height < 750
      //           ? 12
      //           : 14,
      // )
    ]
  ];
}
