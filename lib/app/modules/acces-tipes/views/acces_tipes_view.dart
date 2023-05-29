import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/acces_tipes_controller.dart';

class AccesTipesView extends GetView<AccesTipesController> {
  const AccesTipesView({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.065),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height:
                    // pading de la barra de notificaciones
                    MediaQuery.of(context).padding.top,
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
                'Tyipo de acceso',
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
              if (GlobalMemory.to.institution.tiposAccesos.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: GlobalMemory.to.institution.tiposAccesos.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          controller.onTapCard(index);
                        },
                        child: CardRepresentateWidget(
                          names: GlobalMemory
                              .to.institution.tiposAccesos[index].tipoAcceso,
                          urlImage: GlobalMemory.to.institution.ultimoLogo.path,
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
