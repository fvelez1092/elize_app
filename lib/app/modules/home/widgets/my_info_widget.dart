import 'package:elize_app/app/data/helper.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerSectionWidget(children: [
      Center(
        child: CircleAvatar(
          backgroundColor: Colors.transparent,
          radius: 45,
          child: Image.network(
            "$imageUrl/${dashboardController.representativeSelected.rutaFoto}",
            // width: 50,
            // height: 50,
            fit: BoxFit.contain,
            // color: Get.theme.colorScheme.onSurface,
          ),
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
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.estudiante,
                Icons.person),
            const SizedBox(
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
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.curso, Icons.school),
            const SizedBox(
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
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.periodo,
                Icons.calendar_today),
          ],
        ),
      ),
      const SizedBox(
        height: 10,
      ),
      buttons()
    ]);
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
        const SizedBox(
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
              style: const TextStyle(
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
