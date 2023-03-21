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
      header: const WaterDropHeader(
        complete: Icon(Icons.check, color: Colors.blue),
        waterDropColor: Colors.blue,
      ),
      footer: const ClassicFooter(
        loadStyle: LoadStyle.ShowWhenLoading,
        completeDuration: Duration(milliseconds: 500),
      ),
      onRefresh: controller.fetchDontReadComunications,
      onLoading: controller.fetchDontReadComunications,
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
          )
        ],
      ),
    );
  }
}
