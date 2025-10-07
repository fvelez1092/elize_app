import 'package:elize/app/data/dummy_arrival.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/appbar_carousel.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/category_tab.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/fade_in_animation.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/shoes_card.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/side_in_animation.dart';
import 'package:elize/app/modules/utils/custom_color.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/pasarela_controller.dart';

/// Vista principal del modulo de pasarela de pagos
///
/// Muestra el catalogo de productos/servicios disponibles
/// para compra con las siguientes caracteristicas:
/// - Carousel de ofertas destacadas
/// - Categorias de productos
/// - Lista de productos disponibles
/// - Navegacion a detalles de producto
/// - Opcion de pago con tarjeta nueva o tokenizada
class PasarelaView extends GetView<PasarelaController> {
  const PasarelaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const AppbarCarouselWidget(),
              const SizedBox(height: 25.0),
              SideInAnimation(
                delay: 3,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CategoryTab(
                        func: () {
                          Get.toNamed(Routes.INFO_CUSTOMER);
                        },
                        name: "Datos Facturacion",
                        color: color6,
                        icon: "assets/images/profile.png",
                      ),
                      CategoryTab(
                        func: controller.registerCard,
                        name: "Agregar Tarjeta",
                        color: color5,
                        icon: "assets/images/card.png",
                      ),
                      CategoryTab(
                        func: controller.openCard,
                        name: "Ver Tarjetas",
                        color: color7,
                        icon: "assets/images/wallet.png",
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25.0),
              FadeInAnimation(
                delay: 5,
                child: Container(
                  padding: const EdgeInsets.only(left: 20.0),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25)),
                    color: Color(color1),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 25.0),
                      SideInAnimation(
                        delay: 6,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Los más recientes",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0,
                                ),
                              ),
                              MaterialButton(
                                onPressed: () {},
                                color: const Color(color4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: const Text(
                                  "Mostrar más",
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 260.0,
                        child: ListView.builder(
                          itemCount: dummyArrival.length,
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            var shoes = dummyArrival[index];
                            return SideInAnimation(
                              delay: 6,
                              child: InkWell(
                                onTap: () {
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (context) => ShoesDetailView(
                                  //       shoes: shoes,
                                  //       isToken: controller.isToken.value,
                                  //       dwTokenCardRsp: controller.tokenRsp,
                                  //     ),
                                  //   ),
                                  // );
                                  Get.toNamed(Routes.SHOES_DETAIL, arguments: {
                                    "shoes": shoes,
                                    "isToken": controller.isToken.value,
                                    "dwTokenCardRsp": controller.tokenRsp,
                                  });
                                },
                                child: ShoesCard(shoes: shoes),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
