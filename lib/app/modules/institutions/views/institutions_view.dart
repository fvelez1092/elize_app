import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/institutions_controller.dart';

class InstitutionsView extends GetView<InstitutionsController> {
  const InstitutionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MyTitleBarWidget(title: 'Instituciones'),
              // SizedBox(
              //   height: 10,
              // ),
              Text(
                'Por favor seleccione una institución',
                style: TextStyle(
                  // fontSize: 20,
                  color: Get.theme.colorScheme.primary,

                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),
              const SizedBox(
                height: 15,
              ),
              if (GlobalMemory.to.institutions!.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount:
                        GlobalMemory.to.institutions!.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          controller.onTapCard(index);
                        },
                        child: CardRepresentateWidget(
                          names: GlobalMemory
                              .to.institutions![index].institucion,
                          course: GlobalMemory
                              .to.institutions![index].nombresUsuario,
                              urlImage: GlobalMemory
                              .to.institutions![index].ultimoLogo.path,
                          
                        ),
                      );
                    },
                  ),
                )
              else
                const Center(
                  child: Text('No hay representantes'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
