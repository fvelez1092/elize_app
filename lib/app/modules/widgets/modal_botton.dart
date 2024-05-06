import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/utils/utils.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/themes/light_theme.dart';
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
        return SizedBox(
          // height: Get.size.height * 0.75,
          height:
              ((length * 75) + 150) > MediaQuery.of(context).size.height * 0.65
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
                                roles: GlobalMemory
                                    .to.accessType.datosPersonal![index].roles,
                                indexPeriod: index,
                              );
                            }
                          },
                          child: CardRepresentateWidget(
                            names: representatives?[index].estudiante ??
                                periodos![index].periodo,
                            course: representatives?[index].curso,
                            paralelo: representatives?[index].paralelo,
                            modality: "[${representatives?[index].seccion}]",
                            urlImage: representatives?[index].rutaFoto ??
                                periodos![index].logoPeriodo!.thumbnail,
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
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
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
                        Text("Opciones para subir archivos",
                            style: TextStyle(
                              fontSize: Get.height < 700 ? 11 : 13,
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
                          text: "De la galería",
                          icon: Icons.photo_outlined,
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
        );
      });
}
