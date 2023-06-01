import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize/app/modules/home/widgets/row_see_more_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) => RefreshWidget(
        controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          // crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const MyInfoWidget(),
            const SizedBox(
              height: 10,
            ),
            RowSeeMoreWidget(
              title: "Actividades pendientes",
              onPressed: () {
                print("hola mundo");
              },
            ),
            const SizedBox(
              height: 10,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 130 : 150,
              child: Obx(
                () => controller.pendingActivity.isEmpty
                    ? const CardGenericWidget(
                        isExpanded: true,
                        child: Text("vacio"),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.pendingActivity.length,
                        itemBuilder: (context, index) {
                          return CardGenericWidget(
                            margin: const EdgeInsets.only(right: 15),
                            child: ActivitiePendingWidget(
                              activity: controller.pendingActivity[index],
                            ),
                          );
                        },
                      ),
              ),
            ),
            RowSeeMoreWidget(
              title: "Comunicaciones no leídas",
              onPressed: () {
                print("hola mundo");
              },
            ),
            const SizedBox(
              height: 10,
            ),
            ComunicationsWidget(
              title: "Comunicaciones no leídas",
              all: false,
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
