import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/refresh_widget.dart';
import 'package:elize_app/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/comunications_controller.dart';

class ComunicationsView extends GetView<ComunicationsController> {
  const ComunicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshWidget(
      controller: controller.refreshController,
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
          SearchWidget(
              controller: controller.searchController,
              onSearchChanged: controller.onSearchChanged,
              clearSearch: controller.clearSearch),
          const SizedBox(height: 10),
          ComunicationsWidget(
            title: "Comunicaciones",
            all: true,
          )
        ],
      ),
    );
  }
}
