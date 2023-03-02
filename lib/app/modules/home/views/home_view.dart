import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize_app/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize_app/app/modules/home/widgets/activities_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(
            height: 10,
          ),
          Text(GlobalMemory.to.institution.institucion,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.end),
          SizedBox(
            height: 10,
          ),
          MyInfoWidget(),
          SizedBox(
            height: 20,
          ),
          ActivitiesWidget(),
          SizedBox(
            height: 20,
          ),
          ComunicationsWidget()
        ],
      ),
    );
  }
}
