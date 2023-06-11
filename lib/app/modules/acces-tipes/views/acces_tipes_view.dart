import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/acces_tipes_controller.dart';

class AccesTipesView extends GetView<AccesTipesController> {
  const AccesTipesView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: GlobalMemory.to.padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              InkWell(
                onTap: () async {
                  if (GlobalMemory.to.institutions!.length > 1) {
                    Get.offAllNamed(Routes.institutions);
                  } else {
                    await GlobalMemory.to.logout();
                    Get.offAllNamed(Routes.login);
                  }
                },
                child: Container(
                  // padding: const EdgeInsets.all(7),
                  width: GlobalMemory.to.height < 750 ? 38 : 42,
                  height: GlobalMemory.to.height < 750 ? 38 : 42,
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
                'Tipo de acceso',
                style: TextStyle(
                  fontSize: height < 850 ? 18 : 20,
                  color: Get.theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(
                height: height * 0.005,
              ),
              Text(
                'Selecciona el tipo de acceso con el que deseas trabajar',
                style: TextStyle(
                  fontSize: height < 850 ? 12 : 14,
                  color: Get.theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(
                height: height * 0.02,
              ),
              if (GlobalMemory.to.institution.tiposAccesos.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: GlobalMemory.to.institution.tiposAccesos.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          controller.onTapCard(
                              index,
                              GlobalMemory.to.institution.tiposAccesos[index]
                                  .idtipoAcceso);
                        },
                        child: CardRepresentateWidget(
                          names: GlobalMemory
                              .to.institution.tiposAccesos[index].tipoAcceso,
                              course: GlobalMemory
                              .to.institution.nombresUsuario,
                          urlImage:
                              GlobalMemory.to.institution.ultimoLogo?.path,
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
