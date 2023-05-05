import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        right: 15,
        left: 15,
      ),
      height: 50 + MediaQuery.of(context).padding.top,
      alignment: Alignment.bottomCenter,
      color: Get.theme.colorScheme.surface,
      child: Row(
        children: <Widget>[
          //  image from assets
          // iconbutton without padding
          IconButton(
            // materialTapTargetSize: MaterialTapTargetSize.padded,
            visualDensity: VisualDensity.compact,
            onPressed: () {
              // open the drawer
              Get.focusScope!.unfocus();
              Scaffold.of(context).openDrawer();
            },
            icon: const Icon(
              Icons.menu,
              size: 25,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          // image fron network,
          Obx(
            () => ConnectionSubscriptionController.to.status ==
                    ConnecctionStatus.online
                ? Image.network(
                    "$filesUrl/${dashboardController.representativeSelected.logoPeriodo.path}",
                    width: 100,
                    // height: 20,
                    fit: BoxFit.contain,
                    // cacheHeight: 20 ,
                  )
                : Image.asset(
                    "assets/images/elizelogo.png",
                    width: 100,
                    // height: 50,
                    fit: BoxFit.contain,
                    // color: Get.theme.colorScheme.onSurface,
                  ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              modalBottomRepresentatives(context,
                  representatives: dashboardController.representativesActives);
              // showBottomPerfil(context);
            },
            icon: const Icon(
              Icons.people,
              size: 25,
            ),
            color: Get.theme.colorScheme.onSurface,
          ),
        ],
      ),
    );
  }
}
