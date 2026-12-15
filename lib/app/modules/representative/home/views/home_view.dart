import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/representative/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/representative_comunication_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/my_info_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
// import 'package:elize/app/modules/widgets/refresh_widget.dart';
// import flutter_svg

import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) => RefreshIndicator(
        // controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          // crossAxisAlignment: CrossAxisAlignment.end,
          children: homeRepresentative(),
        ),
      ),
    );
  }

  List<Widget> homeRepresentative() {
    return [
      MyInfoWidget(
        loadingTotal: controller.loadingTotal,
      ),
      SizedBox(height: 18),
      _HomeSectionHeader(
        title: 'Actividades pendientes',
        icon: Icons.calendar_today_outlined,
        onPressed: () {
          // ir a actividades pendientes 22
          dashboardController.onItemTappedDrawer(
              dashboardController.modules.modulos.firstWhere((element) =>
                  // url de aula virtual
                  element.url == "aula_virtual"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 700
            ? 150
            : Get.height < 750
                ? 140
                : 155,
        child: Obx(() {
          // Mostrar skeleton mientras se carga inicialmente
          if (controller.loadingActivities.value) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5, // Mostrar 5 elementos skeleton
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 15),
                  color: Colors.transparent,
                  child: CardGenericWidget(
                    child: ActivitiePendingWidget(
                      activity: null, // Pasar null para skeleton
                      loading: true, // Forzar skeleton
                    ),
                  ),
                );
              },
            );
          }

          // Mostrar mensaje de "no hay actividades" cuando la lista está vacía
          if (controller.pendingActivity.isEmpty) {
            return _HomeEmptyCard(
              icon: Icons.check_circle_outline_rounded,
              title: 'Todo al día',
              subtitle: 'No tienes actividades pendientes.',
            );
          }

          // Mostrar lista real de actividades
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.pendingActivity.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.classActivityDetail,
                      arguments: controller.pendingActivity[index]);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 15),
                  color: Colors.transparent,
                  child: CardGenericWidget(
                    child: ActivitiePendingWidget(
                      activity: controller.pendingActivity[index],
                      loading: false, // No mostrar skeleton para datos reales
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      _HomeSectionHeader(
        title: 'Comunicados recientes',
        icon: Icons.mail_outline_rounded,
        showAction: true,
        onPressed: () {
          // ir a comunicaciones 20
          dashboardController.onItemTappedDrawer(
              dashboardController.modules.modulos.firstWhere((element) =>
                  // url de comunicaiones
                  element.url == "mis_comunicaciones"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 130 : 150,
        child: Obx(
          () => controller.comunicationsToShowInHome.isEmpty &&
                  !controller.loadingADrComunications.value
              ? const _HomeEmptyCard(
                  icon: Icons.mail_outline_rounded,
                  title: 'Sin nuevos comunicados',
                  subtitle: 'Aquí aparecerán las novedades del colegio.',
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.loadingADrComunications.value
                      ? 5
                      : controller.comunicationsToShowInHome.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (controller.loadingADrComunications.value) return;
                        Get.find<ComunicationsController>().onTapComunication(
                          comunication:
                              controller.comunicationsToShowInHome[index],
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        color: Colors.transparent,
                        child: CardGenericWidget(
                          child: NewComunicationWidget(
                            comunication: controller
                                    .loadingADrComunications.value
                                ? null
                                : controller.comunicationsToShowInHome[index],
                            loading: controller.loadingADrComunications.value,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      )
    ];
  }
}

class _HomeSectionHeader extends StatelessWidget {
  const _HomeSectionHeader(
      {required this.title,
      required this.icon,
      required this.onPressed,
      this.showAction = false});
  final String title;
  final IconData icon;
  final VoidCallback onPressed;
  final bool showAction;

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF492818);
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(children: [
        Icon(icon, color: ink, size: 22),
        const SizedBox(width: 10),
        Expanded(
            child: Text(title,
                style: TextStyle(
                    color: ink, fontSize: 17, fontWeight: FontWeight.w700))),
        if (showAction)
          TextButton(
              onPressed: onPressed,
              child: Text('Ver todos  →',
                  style: TextStyle(color: ink, fontSize: 12))),
      ]),
    );
  }
}

class _HomeEmptyCard extends StatelessWidget {
  const _HomeEmptyCard(
      {required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? Colors.white : const Color(0xFF492818);
    return SizedBox(
      width: double.infinity,
      child: ElizeGlass(
        blur: true,
        highContrast: true,
        radius: 18,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, color: ink, size: 31),
              const SizedBox(height: 5),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: ink, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style:
                    TextStyle(color: ink.withValues(alpha: .84), fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
