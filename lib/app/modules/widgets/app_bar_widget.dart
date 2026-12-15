import 'theme_toggle_button.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key, this.text, required this.onPressedBack});

  final String? text;

  final Function() onPressedBack;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var height = MediaQuery.of(context).size.height;
    return Container(
      padding: GlobalMemory.to.padding,
      width: double.infinity,
      height: height * 0.08,
      decoration: const BoxDecoration(
          // color: ColorsApp.blue,
          // border:
          //     Border(bottom: BorderSide(color: ColorsApp.lineDrawer, width: 2)),
          ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onPressedBack,
            child: Container(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.inverseSurface,
                borderRadius: const BorderRadius.all(Radius.circular(50)),
              ),
              padding: const EdgeInsets.all(7),
              child: Icon(
                // remove padding
                // splashColor: Colors.transparent,
                // focusColor: Colors.transparent,

                // icon: Icon(
                Icons.arrow_back_outlined,
                size: 20,
                color: Get.theme.colorScheme.onPrimary,
                // ),
                // more weight
                // weight: 50,
                // fill: 15,
                // grade: 25,
              ),
            ),
          ),
          // CENTER
          SizedBox(
            width: Get.height < 750 ? 10 : 15,
          ),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Text(
                text ?? "",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
          ),
          const ThemeToggleButton(),
          // if (text != null)
          //   Text(
          //     text!,
          //     style: const TextStyle(
          //         fontSize: 18,
          //         fontWeight: FontWeight.w800,
          //         color: ColorsApp.textAppBarSection),
          //   ),
        ],
      ),
    );
  }
}
