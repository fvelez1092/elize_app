import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../controllers/comunications_controller.dart';

class ComunicationsView extends GetView<ComunicationsController> {
  const ComunicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: controller.refreshController,
      enablePullDown: true,
      enablePullUp: true,
      header: WaterDropHeader(
        complete: const Icon(Icons.check, color: Colors.green),
        waterDropColor: Get.theme.colorScheme.primary,
      ),
      footer: const ClassicFooter(
        loadStyle: LoadStyle.ShowWhenLoading,
        noDataText: "No hay más comunicaciones",
        loadingText: "Cargando...",
        idleIcon: Icon(Icons.arrow_upward),
        idleText: "Desliza para cargar más",
        failedText: "Error al cargar",
        failedIcon: Icon(Icons.error),
        canLoadingIcon: Icon(Icons.arrow_downward),
        canLoadingText: "Suelta para cargar más",
        noMoreIcon: Icon(Icons.arrow_upward),
        spacing: 20,
        height: 60,
        completeDuration: Duration(milliseconds: 800),
      ),
      onRefresh: controller.fetchComunications,
      onLoading: controller.fetchComunications,
      child: BodyWidget(
        children: [
          const SizedBox(
            height: 10,
          ),
          Text(GlobalMemory.to.institution.institucion,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.end),
          const SizedBox(
            height: 10,
          ),
          ComunicationsWidget(
            title: "Comunicaciones",
            all: true,
          )
        ],
      ),
    );
  }
}
