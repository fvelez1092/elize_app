import 'package:elize/app/data/models/global/modules_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';

class SpeedDialPersonalWidget extends StatelessWidget {
  const SpeedDialPersonalWidget({super.key, required this.modulosDetalle});
  final List<ModulosDetalle> modulosDetalle;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    HomePersonalController hpc = Get.find<HomePersonalController>();
    return SpeedDial(
      // animatedIcon: AnimatedIcons.menu_close,
      // icon: Icons.edit_outlined, // cambiar el icono de hamburguesa
      // activeIcon: Icons.close, // cambiar el icono de cerrar
      animatedIconTheme: const IconThemeData(size: 25.0),
      closeManually: false,
      spacing: 10,
      curve: Curves.bounceIn,
      overlayColor: Colors.black,

      overlayOpacity: 0.32,
      onOpen: () {}, //print('OPENING DIAL'),
      onClose: () {}, //print('DIAL CLOSED'),
      tooltip: 'Actividades',
      heroTag: 'speed-dial-hero-tag',
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      childrenButtonSize: const Size(43, 53),
      buttonSize: const Size(51, 51),
      spaceBetweenChildren: 7,

      // childPadding: const EdgeInsets.all(0),
      // shape: const CircleBorder(),
      animatedIcon: AnimatedIcons.menu_close,
      // icon: Icons.edit_outlined,
      // animatedIcon: AnimatedIcons,
      // activeIcon: Icons.close,
      children: modulosDetalle
          .map((e) =>
              // este tiene una propiedad que es una lista por cada item quiero un speedDialChild
              e.actividades
                  .where((element) => element.privilegios.first.visualizar)
                  .map((e) => SpeedDialChild(
                        // borde rectangular redondeado con padding
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        elevation: 0,
                        // foregroundColor: Colors.transparent,

                        label: e.actividad,
                        child: Icon(
                          //iconDataSpeedPersonal(hexaintFromString("0xe038")),
                          e.id == 90 || e.id == 109
                              ? Icons.note_alt_outlined
                              : e.id == 97
                                  ? Icons.fact_check_outlined
                                  : Icons.add,
                          size: 25,
                          color: Get.theme.colorScheme.onSurface,
                        ),
                        backgroundColor: dark
                            ? scheme.surfaceContainerHigh
                            : const Color(0xFFFFF5E9),

                        // label: e.actividad,
                        labelWidget: Container(
                          margin: const EdgeInsets.only(right: 10),
                          child: ElizeGlass(
                            blur: true,
                            highContrast: true,
                            radius: 12,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            child: Text(
                              e.actividad,
                              style: TextStyle(
                                color: scheme.onSurface,
                                fontSize: Get.height < 750 ? 13 : 15,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        // onLongPress: null,
                        // labelBackgroundColor: Colors.transparent,
                        visible: true,
                        onTap: e.privilegios.first.registrar
                            ? () {
                                if (hpc.dataPartial == null) return;
                                if (e.id == 90) {
                                  Get.toNamed(Routes.personalCreateActivitie);
                                } else if (e.id == 109) {
                                  Get.toNamed(Routes.personalCreateResource);
                                }
                                // idclase = 3053
                                // idparcial = 258
                                // idcursoparalelo = 472
                                else if (e.id == 97) {
                                  Get.toNamed(Routes.perosnalAttendace);
                                }
                              }
                            : null,
                      )))
          .expand((element) => element)
          .toList(),

      child: const Icon(Icons.add),
    );
  }
}
