import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.transparent,
            radius: 45,
            child: Image.asset(
              'assets/images/boy 1.png',
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.background,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 41, vertical: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Estudiante:",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.primary,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                row(GlobalMemory.to.representative.estudiante, Icons.person),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Curso:",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.primary,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                row(GlobalMemory.to.representative.curso, Icons.school),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Periodo lectivo:",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.primary,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                row(GlobalMemory.to.representative.periodo,
                    Icons.calendar_today),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          buttons()
        ],
      ),
    );
  }

  Row buttons() {
    return Row(
      children: [
        Expanded(
          child: MyButtonWidget(
            onPressed: () {},
            text: "Aula de clases",
            icon: Icon(
              Icons.school,
              color: Get.theme.colorScheme.surface,
              size: 17,
            ),
            fontSize: 13,
            height: 35,
          ),
        ),
        SizedBox(
          width: 9,
        ),
        Expanded(
          child: MyButtonWidget(
            onPressed: () {},
            text: "Calificaciones",
            icon: Icon(
              // icon papel
              Icons.article,
              color: Get.theme.colorScheme.surface,
              size: 17,
            ),
            fontSize: 13,
            height: 35,
          ),
        ),
      ],
    );
  }

  Container row(String text, IconData iconData) {
    return Container(
      padding: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        // color: Get.theme.colorScheme.background,
        // borderRadius: BorderRadius.circular(10),
        border: Border(
          bottom: BorderSide(
            color: Get.theme.colorScheme.onSurface,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            iconData,
            color: Get.theme.colorScheme.onPrimary,
            size: 17,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xff969696),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
