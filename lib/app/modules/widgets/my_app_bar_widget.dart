import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/widgets/modal_botton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: 60,
      color: Get.theme.colorScheme.surface,
      child: Row(
        children: <Widget>[
          //  image from assets
          Image(
            image: AssetImage('assets/images/elizelogo.png'),
            height: 40,
          ),
          Spacer(),
          IconButton(
            onPressed: () {
              modalBottomDocument(context,
                  representatives: GlobalMemory.to.representatives);
            },
            icon: Icon(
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
