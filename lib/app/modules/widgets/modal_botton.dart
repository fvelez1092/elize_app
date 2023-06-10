import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/task/controllers/task_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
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
                "Seleccione un estudiante",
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
                          paralelo: representatives[index].paralelo,
                          modality: "[${representatives[index].seccion}]",
                          urlImage: representatives[index].rutaFoto,
                          isSelected:
                              representatives[index].idpersonaEstudiante ==
                                  dashboardController.representativeSelected
                                      .idpersonaEstudiante,
                        ),
                      );
                    }),
              )
            ],
          ),
        );
      });
}
