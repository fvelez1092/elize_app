import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/perfil_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/form_profile_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:get/get.dart';
// import 'package:get/get.dart';

modalBottomRepresentatives(context,
    {required List<Representado> representatives}) {
  showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      )),
      context: context,
      // height 50% screen
      isScrollControlled:
          true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
      builder: (builder) {
        return Container(
          // height: Get.size.height * 0.75,
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Representados",
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: Color(0xff494949)),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.close,
                      size: 20,
                    ),
                    color: const Color(0xff464646),
                  ),
                ],
              ),
              const Divider(
                color: Color(0xff464646),
                // thickness: 1,
                height: 1,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                "Seleccione un representante",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                ),
                textAlign: TextAlign.start,
              ),
              const SizedBox(
                height: 15,
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: representatives.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          dashboardController
                              .onTapCardChangeRepresentative(index);
                        },
                        child: CardRepresentateWidget(
                          names: representatives[index].estudiante,
                          course: representatives[index].curso,
                        ),
                      );
                    }),
              )
            ],
          ),
        );
      });
}

void showBottomPerfil(BuildContext context, Perfil profile) {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
    )),
    context: context,
    isScrollControlled:
        true, // Esta propiedad hace que el BottomSheet ocupe toda la pantalla
    builder: (context) => SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        height: MediaQuery.of(context).size.height *
            0.8, // Aquí defines el tamaño del BottomSheet
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Aquí agregarías los widgets que conforman tu BottomSheet
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Perfil del representante",
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: ColorsApp.black),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.close,
                    size: 20,
                    color: ColorsApp.black,
                  ),
                  color: ColorsApp.black,
                ),
              ],
            ),
            const Divider(
              color: ColorsApp.black,
              thickness: 0.5,
              height: 0.5,
            ),
            const SizedBox(
              height: 10,
            ),
            CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: 30,
                child: Obx(
                  () => ConnectionSubscriptionController.to.status ==
                          ConnecctionStatus.online
                      ? Image.network(
                          "$filesUrl/${dashboardController.representativeSelected.rutaFoto}",

                          // width: 50,
                          // height: 50,
                          fit: BoxFit.contain,
                          // color: Get.theme.colorScheme.onSurface,
                        )
                      : Image.asset(
                          "assets/images/boy 1.png",
                          width: 80,
                          height: 80,
                          fit: BoxFit.contain,
                          // color: Get.theme.colorScheme.onSurface,
                        ),
                )),
            const SizedBox(
              height: 10,
            ),
            const Text("Cédula: ",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ColorsApp.titleDrawer),
                textAlign: TextAlign.start),
            Text(profile.cedula,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ColorsApp.titleDrawer),
                textAlign: TextAlign.start),
            MyForm()
          ],
        ),
      ),
    ),
  );
}
