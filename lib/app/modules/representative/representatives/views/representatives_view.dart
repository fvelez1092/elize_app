import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/representatives_controller.dart';

class RepresentativesView extends GetView<RepresentativesController> {
  const RepresentativesView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(
              //   height:
              //       // pading de la barra de notificaciones
              //       MediaQuery.of(context).padding.top,
              // ),
              if (!GlobalMemory.to.isPersonal &&
                      (GlobalMemory.to.institution.tiposAccesos.length > 1 ||
                          GlobalMemory.to.institutions!.length > 1) ||
                  GlobalMemory.to.isPersonal &&
                      (GlobalMemory.to.accessType.datosPersonal!.length > 1 ||
                          GlobalMemory.to.institutions!.length > 1))
                const SizedBox(
                  height: 10,
                ),
              if (!GlobalMemory.to.isPersonal &&
                      (GlobalMemory.to.institution.tiposAccesos.length > 1 ||
                          GlobalMemory.to.institutions!.length > 1) ||
                  GlobalMemory.to.isPersonal &&
                      (GlobalMemory.to.accessType.datosPersonal!.length > 1 ||
                          GlobalMemory.to.institutions!.length > 1))
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    // padding: const EdgeInsets.all(7),
                    width: Get.height < 750 ? 38 : 42,
                    height: Get.height < 750 ? 38 : 42,
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.background,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 22,
                    ),
                  ),
                ),
              Container(
                // color: Colors.red.shade100,
                height: height * 0.05,
              ),
              Center(child: LogoWidget(height: height * 0.12)),
              SizedBox(
                height: height * 0.05,
              ),
              Text(
                !GlobalMemory.to.isPersonal ? 'Mis representados' : 'Mis roles',
                style: TextStyle(
                  fontSize: height < 800 ? 18 : 20,
                  color: Get.theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(
                height: height * 0.005,
              ),
              Text(
                'Selecciona un ${!GlobalMemory.to.isPersonal ? "estudiante" : "rol"} para continuar',
                style: TextStyle(
                  fontSize: height < 800 ? 12 : 14,
                  color: Get.theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.normal,
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(
                height: height * 0.02,
              ),
              if (!GlobalMemory.to.isPersonal)
                if (GlobalMemory.to.accessType.representatives!.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      itemCount: GlobalMemory.to.accessType.representatives!.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            controller.onTapCard(index);
                          },
                          child: CardRepresentateWidget(
                            names: GlobalMemory.to.accessType.representatives![index].estudiante,
                            course: GlobalMemory.to.accessType.representatives![index].curso,
                            urlImage: GlobalMemory.to.accessType.representatives![index].rutaFoto,
                          ),
                        );
                      },
                    ),
                  )
                else
                  const Center(
                    child: Text('No hay representantes'),
                  ),
              if (GlobalMemory.to.isPersonal)
                if (GlobalMemory.to.accessType.datosPersonal!.isNotEmpty)
                  Expanded(
                    child: ListView.builder(
                      itemCount: GlobalMemory.to.periodSelected.roles.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            controller.onTapCard(index);
                          },
                          child: CardRepresentateWidget(
                            names: GlobalMemory.to.periodSelected.roles[index].rol,
                          ),
                        );
                      },
                    ),
                  )
                else
                  const Center(
                    child: Text('No hay roles'),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
