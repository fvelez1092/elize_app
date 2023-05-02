import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardRepresentateWidget extends StatelessWidget {
  const CardRepresentateWidget({
    super.key,
    required this.names,
    this.course,
    this.paralelo,
    // required this.onTap,
  });
  final String names;
  final String? course;
  final String? paralelo;
  // final Function onTap ;

  @override
  Widget build(BuildContext context) {
    return Container(
        // width: 100,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        // height: 100,
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Get.theme.colorScheme.onBackground,
          // color: Get.theme.colorScheme.onBackground,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: 22,
              child:Image.asset('assets/images/boy 1.png', )
            ),
            const SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // const Text(
                //   'Nombres:',
                //   style: TextStyle(
                //       color: Colors.black,
                //       fontWeight: FontWeight.bold,
                //       fontSize: 13),
                // ),
                // const SizedBox(
                //   height: 4,
                // ),
                Text(names, style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.secondaryContainer, fontWeight: FontWeight.bold)),
                const SizedBox(
                  height: 5,
                ),
                // const Text(
                //   'Curso:',
                //   style: TextStyle(
                //       color: Colors.black,
                //       fontWeight: FontWeight.bold,
                //       fontSize: 13),
                // ),
                // const SizedBox(
                //   height: 4,
                // ),
                if (course != null)
                  Row(
                    children: [
                      Text(course!, style: const TextStyle(fontSize: 12, color: ColorsApp.titleDrawer)),
                      if (paralelo != null)
                        const Text(" - ", style: TextStyle(fontSize: 12, color: ColorsApp.titleDrawer)),
                      Text(paralelo ?? "",
                          style: const TextStyle(fontSize: 12, color: ColorsApp.titleDrawer)),
                    ],
                  ),
              ],
            )
          ],
        ));
  }
}
