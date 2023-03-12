import 'package:elize_app/app/modules/home/widgets/comunications_widget.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize_app/app/modules/home/widgets/activities_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(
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
            ComunicationsWidget(
              title: "Comunicaciones no leidas",
            ),
            const SizedBox(
              height: 20,
            ),
            ActivitiesWidget(),
          ],
        ),
      ),
    );
  }
}
