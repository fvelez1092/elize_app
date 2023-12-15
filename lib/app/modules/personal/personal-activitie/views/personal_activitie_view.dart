import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-activitie/widgets/activity_card_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_activitie_controller.dart';

class PersonalActivitieView extends GetView<PersonalActivitieController> {
  const PersonalActivitieView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            MyAppBarWidget(
              text: controller.subject.asignatura ?? '',
              onPressedBack: () {
                // if (controller.isLoading.value) return;
                Get.back();
              },
              showChangeRepresentative: false,
            ),
            Padding(
              padding: GlobalMemory.to.padding,
              child: SearchWidget(
                controller: controller.serachController,
                onSearchChanged: () {},
                clearSearch: () {},
                isSearching: controller.isLoading,
              ),
            ),
            SizedBox(height: Get.height < 750 ? 4 : 5),
            Expanded(
              child: Padding(
                padding: GlobalMemory.to.padding,
                child: RefreshIndicator(
                  onRefresh: () async {
                    await controller.getData();
                  },
                  child: Obx(
                    () => ListView.builder(
                      itemCount: controller.listActivitie.isEmpty || controller.isLoading.value
                          ? 5
                          : controller.listActivitie.length,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) => GestureDetector(
                        onTap: () {
                          if (controller.isLoading.value) return;
                          modalBottomActions(context);
                        },
                        child: ActivityCardWidget(
                            activity: controller.isLoading.value ? null : controller.listActivitie[index],
                            isLoading: controller.isLoading),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
