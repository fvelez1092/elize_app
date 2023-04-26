import 'package:elize/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize/app/modules/home/widgets/activities_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_)=> RefreshWidget(
        controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          // crossAxisAlignment: CrossAxisAlignment.end,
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
            const MyInfoWidget(),
            const SizedBox(
              height: 20,
            ),
            Obx(
              () => ActivitiesWidget(
                // ignore: invalid_use_of_protected_member
                activities: controller.pendingActivity,
                more5Activities: controller.more5,
                isLoading: controller.loadingActivities.value,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            ComunicationsWidget(
              title: "Comunicaciones no leidas",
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
