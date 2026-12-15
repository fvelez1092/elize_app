import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({super.key, required this.loadingTotal});

  final RxBool loadingTotal;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? ElizePalette.cream : const Color(0xFF492818);
    final edge = context.elize.edge;
    final student = dashboardController.representativeSelected;
    final controller = Get.find<HomeController>();

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => modalBottomRepresentatives(
          context,
          representatives: dashboardController.modules.representados,
          periodos: GlobalMemory.to.accessType.datosPersonal,
        ),
        child: ElizeGlass(
          blur: true,
          highContrast: true,
          radius: 18,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(children: [
            _studentAvatar(dark),
            const SizedBox(width: 12),
            Container(width: 1, height: 40, color: edge),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(student?.estudiante ?? 'Estudiante',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(student?.cursoParalelo ?? 'Curso',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: ink.withValues(alpha: .82), fontSize: 13)),
                ])),
            Icon(Icons.chevron_right_rounded, color: ink, size: 26),
          ]),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(6, 8, 6, 10),
        child: Text('Período lectivo ${student?.periodo ?? ''}',
            style: TextStyle(color: ink, fontSize: 13)),
      ),
      Row(children: [
        Expanded(
            child: EnableWidget(
          absorber: !dashboardController.modules.modulos
              .any((module) => module.id == 27),
          child: Obx(() => _summaryCard(
                edge: edge,
                ink: ink,
                icon: Icons.account_balance_wallet_outlined,
                title: 'Pagos',
                value: controller.totalDeuda.value == 0
                    ? 'Al día'
                    : '\$${controller.totalDeuda.value.toStringAsFixed(2)} pendiente',
                onTap: () => Get.toNamed(Routes.collecting),
                loading: true,
              )),
        )),
        const SizedBox(width: 10),
        Expanded(
            child: Obx(() => _summaryCard(
                  edge: edge,
                  ink: ink,
                  icon: Icons.school_outlined,
                  title: 'Tareas',
                  value: controller.totalTareas.value == 0
                      ? 'Sin pendientes'
                      : '${controller.totalTareas.value} pendientes',
                  onTap: () => dashboardController.onItemTappedDrawer(
                      dashboardController.modules.modulos
                          .firstWhere((m) => m.url == 'mis_tareas')),
                  loading: false,
                ))),
      ]),
    ]);
  }

  Widget _studentAvatar(bool dark) {
    final rutaFoto = dashboardController.representativeSelected?.rutaFoto;
    final hasPhoto = rutaFoto != null &&
        rutaFoto.isNotEmpty &&
        ConnectionSubscriptionController.to.status.value ==
            ConnecctionStatus.online;
    return CircleAvatar(
      radius: 22,
      backgroundColor: dark ? const Color(0xFFFFC785) : const Color(0xFFFFD7AF),
      foregroundImage:
          hasPhoto ? NetworkImage('${ApiConfig.filesUrl}/$rutaFoto') : null,
      onForegroundImageError: hasPhoto ? (_, __) {} : null,
      child: Text(
          _initials(dashboardController.representativeSelected?.estudiante),
          style: const TextStyle(
              color: Color(0xFF462714),
              fontWeight: FontWeight.w700,
              fontSize: 13)),
    );
  }

  String _initials(String? name) {
    final parts = (name ?? 'E').trim().split(RegExp(r'\s+'));
    return parts
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0].toUpperCase())
        .join();
  }

  Widget _summaryCard({
    required Color edge,
    required Color ink,
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
    required bool loading,
  }) =>
      ElizeGlass(
        blur: true,
        highContrast: true,
        radius: 17,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Row(children: [
              Icon(icon, color: ink, size: 24),
              const SizedBox(width: 9),
              Container(width: 1, height: 34, color: edge),
              const SizedBox(width: 9),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(title,
                        style: TextStyle(
                            color: ink,
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                    const SizedBox(height: 3),
                    Skeletonizer(
                        enabled: loading && loadingTotal.value,
                        child: Text(value,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: ink.withValues(alpha: .85),
                                fontSize: 12))),
                  ])),
            ]),
          ),
        ),
      );
}
