import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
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
        
          SearchWidget(
            controller: controller.searchController,
            isSearching: controller.isLoading,
            onSearchChanged: controller.onSearchChanged,
            clearSearch: controller.clearSearch,
          ),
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
