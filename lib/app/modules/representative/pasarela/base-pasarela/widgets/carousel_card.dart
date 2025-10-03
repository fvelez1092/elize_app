import 'package:elize/app/data/models/representative/pasarela/shoes.dart';
import 'package:elize/app/modules/utils/custom_color.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Widget de tarjeta de producto para carousel
///
/// Muestra un producto en formato horizontal con:
/// - Imagen del producto (150x150)
/// - Etiqueta "Ofertas"
/// - Nombre del producto
/// - Boton "PAGA SIN TOKEN" para navegar a detalle
///
/// Parametros:
/// - [shoes]: Modelo del producto a mostrar
class CarouselCard extends StatefulWidget {
  final Shoes shoes;

  const CarouselCard({
    super.key,
    required this.shoes,
  });

  @override
  State<CarouselCard> createState() => _CarouselCardState();
}

class _CarouselCardState extends State<CarouselCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Imagen del producto
          Container(
            width: 150.0,
            height: 150.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              image: DecorationImage(
                image: AssetImage(widget.shoes.urlimage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Informacion y boton
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Ofertas'),
                  Text(
                    widget.shoes.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0,
                    ),
                  ),
                  SizedBox(
                    width: 160,
                    height: 30,
                    child: MaterialButton(
                      color: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      onPressed: () {
                        Get.toNamed(
                          Routes.SHOES_DETAIL,
                          arguments: {'shoes': widget.shoes},
                        );
                      },
                      child: const Text(
                        'PAGA SIN TOKEN',
                        style: TextStyle(
                          fontSize: 10.0,
                          color: Color(color1),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
