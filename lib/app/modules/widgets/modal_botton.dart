import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/utils/utils.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'alerts_personal.dart';
// import 'package:get/get.dart';

modalBottomRepresentatives(context,
    {List<Representado>? representatives, List<Period>? periodos}) {
  var length =
      GlobalMemory.to.isPersonal ? periodos!.length : representatives!.length;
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
          child: SizedBox(
            // height: Get.size.height * 0.75,
            height: ((length * 75) + 150) >
                    MediaQuery.of(context).size.height * 0.65
                ? MediaQuery.of(context).size.height * 0.65
                : (length * 75) + 150,
            // padding: const EdgeInsets.only(
            //   top: 20,
            // ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: periodos != null
                        ? "Periodos lectivos y roles"
                        : "Mis representados",
                    subtitle:
                        "Selecciona un ${periodos != null ? "periodo lectivo" : "representado"}"),
                const SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                    child: ListView.builder(
                        itemCount: GlobalMemory.to.isPersonal
                            ? periodos!.length
                            : representatives!.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if (representatives != null) {
                                dashboardController
                                    .onTapCardChangeRepresentativeRole(
                                  index: index,
                                );
                              } else {
                                Get.back();
                                showModalRoles(
                                  roles: GlobalMemory.to.accessType
                                      .datosPersonal![index].roles,
                                  indexPeriod: index,
                                );
                              }
                            },
                            child: CardRepresentateWidget(
                              names: representatives?[index].estudiante ??
                                  periodos![index].periodo,
                              course: representatives?[index].cursoParalelo,
                              // paralelo: representatives?[index].paralelo,
                              // modality: "[${representatives?[index].seccion}]",
                              urlImage: representatives?[index].rutaFoto ??
                                  periodos![index].logoPeriodoCorto!.thumbnail,
                              isSelected: (!GlobalMemory.to.isPersonal &&
                                      representatives?[index]
                                              .idpersonaEstudiante ==
                                          dashboardController
                                              .representativeSelected!
                                              .idpersonaEstudiante) ||
                                  (GlobalMemory.to.isPersonal &&
                                      periodos![index].idperiodo ==
                                          GlobalMemory
                                              .to.periodSelected.idperiodo),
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

modalBottomSelectItems(context,
    {required List<Item> list,
    required String title,
    required RxInt itemSelected,
    Function(int)? onSelectionChanged}) {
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
                          onTap: () {
                            print(
                                "🔥 MODAL TAP - Item clickeado: ${e.id}, valor actual: ${itemSelected.value}");

                            // Cerrar el modal primero
                            Get.back();

                            // Usar el callback específico si está disponible
                            if (onSelectionChanged != null) {
                              print(
                                  "🔥 MODAL - Usando callback específico para item: ${e.id}");
                              // Pasar el ID clickeado al método específico
                              onSelectionChanged(e.id!);
                            } else {
                              print("🔥 MODAL - Usando callback genérico");
                              // Para callback genérico, manejamos el toggle aquí
                              int newValue;
                              if (itemSelected.value == e.id) {
                                newValue = 0; // Cambiar a "Todos"
                                print("🔥 MODAL - Toggle a 'Todos' (0)");
                              } else {
                                newValue = e.id!; // Seleccionar el item actual
                                print(
                                    "🔥 MODAL - Seleccionando item: $newValue");
                              }

                              itemSelected.value = newValue;
                              print(
                                  "🔥 MODAL - Valor final asignado: ${itemSelected.value}");
                              Get.find<ComunicationsController>()
                                  .fetchOnchangeFilters();
                            }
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

modalBottomPickFilesOptions(context,
    {bool multiple = false,
    required void Function({FilePickerResult? result, XFile? imageCamera})
        action}) {
  // var length = 10;
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen

      isScrollControlled: false,
      builder: (builder) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...topModal(
                    title: "Opciones",
                    subtitle: "Opciones para subir archivos",
                    centerTitleHeight: true,
                    divider: true),
                Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 15,
                    ),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (Platform.isIOS)
                          itemTap(context,
                              text: "Archivos",
                              icon: Icons.folder_outlined,
                              onTap: () => pickFilesManager(
                                  action: action,
                                  galery: true,
                                  multiple: multiple,
                                  allDocuments: true)),
                        itemTap(context,
                            text: Platform.isIOS
                                ? "De la galería"
                                : "De mis archivos",
                            icon: Platform.isIOS
                                ? Icons.photo_outlined
                                : Icons.folder_outlined,
                            onTap: () => pickFilesManager(
                                action: action,
                                galery: true,
                                multiple: multiple,
                                allDocuments: Platform.isAndroid)),
                        itemTap(context,
                            text: "De la cámara",
                            icon: Icons.photo_camera_outlined, onTap: () {
                          pickFilesManager(
                            action: action,
                            galery: false,
                            multiple: multiple,
                          );
                        }),
                      ],
                    ))
              ],
            ),
          ),
        );
      });
}
