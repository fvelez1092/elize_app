import 'package:elize_app/app/data/helper.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:elize_app/app/modules/widgets/modal_botton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 60,
      color: Get.theme.colorScheme.surface,
      child: Row(
        children: <Widget>[
          //  image from assets
          // iconbutton without padding
          InkWell(
            onTap: () {
              // open the drawer
              Scaffold.of(context).openDrawer();
            },
            child: const Icon(
              Icons.menu,
              size: 25,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          // image fron network,
          Image.network(
            "$filesUrl/${dashboardController.representativeSelected.logoPeriodo.path}",
            width: 100,
            // height: 20,
            fit: BoxFit.contain,
            // cacheHeight: 20 ,
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              modalBottomDocument(context,
                  representatives: dashboardController.representativesActives);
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
