/// Vista de detalles de pago (Pasarela Shoes Detail)
/// 
/// Vista principal para mostrar detalles del concepto de pago seleccionado
/// y formulario de datos del cliente antes de procesar el pago.
/// 
/// Flujo de pantalla:
/// 1. Muestra imagen del concepto de pago con animaciones de entrada
/// 2. Despliega nombre, descripción y monto del concepto
/// 3. Presenta formulario de datos del cliente:
///    - Nombre completo
///    - Cédula/documento de identidad
///    - Email
///    - Teléfono
/// 4. Selector de método de pago (tarjeta, efectivo, etc.)
/// 5. Botón para procesar pago que navega a tokenización
/// 
/// Componentes utilizados:
/// - FadeInAnimation: Animaciones de aparición suave
/// - SideInAnimation: Animaciones de entrada lateral
/// - PaymentTypes: Widget selector de métodos de pago
/// 
/// Gestión de estado:
/// - ShoesDetailController: Maneja datos del concepto y del cliente
/// - GlobalMemory: Acceso a datos de institución y usuario
/// 
/// Navegación:
/// - Entrada: Desde pasarela_view con argumentos del concepto
/// - Salida: A tokenize_view con datos de cliente y concepto
/// 
/// NOTA: "Shoes" es nombre del concepto demo, aplica a cualquier tipo de pago
import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/pasarela/customer.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/fade_in_animation.dart';
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/payment_types.dart' as payment_widgets;
import 'package:elize/app/modules/representative/pasarela/base-pasarela/widgets/side_in_animation.dart';
import 'package:elize/app/modules/utils/custom_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/shoes_detail_controller.dart';

class ShoesDetailView extends GetView<ShoesDetailController> {
  const ShoesDetailView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: size.width,
                height: 250.0,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        width: size.width,
                        height: 190.0,
                        decoration: const BoxDecoration(
                          color: Color(color4),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(25),
                            bottomRight: Radius.circular(25),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 25.0,
                      left: 8.0,
                      right: 8.0,
                      child: SideInAnimation(
                        delay: 1,
                        child: Container(
                          width: size.width,
                          height: 200.0,
                          margin: const EdgeInsets.all(15.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.0),
                            image: DecorationImage(
                              image: AssetImage(controller.shoes!.urlimage),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15.0),
              SideInAnimation(
                delay: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          controller.shoes!.price,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 19.0,
                          ),
                        ),
                      ),
                      Container(
                        child: const Row(
                          children: [
                            BoxIcon(icon: Icons.favorite_border),
                            SizedBox(width: 12),
                            BoxIcon(icon: Icons.share),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25.0),
              SideInAnimation(
                delay: 2,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    controller.shoes!.name,
                    style: const TextStyle(
                      fontSize: 20.0,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15.0),
              SideInAnimation(
                delay: 3,
                child: Container(
                  width: double.infinity,
                  height: 100.0,
                  margin: const EdgeInsets.only(left: 20.0),
                  child: ListView.builder(
                    itemCount: controller.shoes!.images.length,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var images = controller.shoes!.images[index];
                      return Container(
                        width: 100,
                        height: 80,
                        margin: const EdgeInsets.only(right: 15.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.0),
                          image: DecorationImage(
                            image: AssetImage(images),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 15.0),
              const SideInAnimation(
                delay: 4,
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    "Select Size",
                    style: TextStyle(
                      fontSize: 17.0,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              SideInAnimation(
                delay: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.center,
                    runAlignment: WrapAlignment.center,
                    direction: Axis.horizontal,
                    children: controller.shoes!.size
                        .map(
                          (e) => Container(
                            width: 50,
                            height: 50,
                            padding: const EdgeInsets.all(6),
                            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Center(
                              child: Text(
                                e,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              const SizedBox(height: 25.0),
              const SideInAnimation(
                delay: 5,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 17.0,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              SideInAnimation(
                delay: 6,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: Text(
                    controller.shoes!.description,
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: FadeInAnimation(
        delay: 2,
        child: Container(
          height: 50,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MaterialButton(
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    6.0,
                  ),
                ),
                onPressed: payNormal,
                child: Text(
                  controller.isToken ? "Comprar con token" : "Comprar",
                  style: const TextStyle(
                    fontSize: 10.0,
                    color: Color(color1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  payNormal() async {
    // SharedPref.prefs = await SharedPreferences.getInstance();

    final customerTemp = GlobalMemory.to.box.read("customerInfo");
    if (customerTemp?.isNotEmpty ?? false) {
      try {
        final customer = Customer.fromJson(json.decode(customerTemp));
        showDialog(
            context: Get.context!,
            builder: (ctx) {
              return AlertDialog(
                title: const Icon(
                  Icons.info_outline,
                ),
                content: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Producto: ${controller.shoes!.name}"),
                      Text(
                        "Pagando: ${controller.shoes!.total}",
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(
                        height: 10.0,
                      ),
                      const Text("Tipo de pago"),
                      const SizedBox(
                        height: 10.0,
                      ),
                      const payment_widgets.RadioGroup(),
                      const SizedBox(
                        height: 30.0,
                      ),
                      MaterialButton(
                        onPressed: () {
                          Navigator.pop(Get.context!);
                          if (controller.isToken) {
                            controller.openPaymentGatewayToken(customer, controller.shoes!, payment_widgets.tpayment);
                          } else {
                            controller.openPaymentGateway(customer, controller.shoes!, payment_widgets.tpayment);
                          }
                        },
                        color: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: const Text(
                          "Pagar",
                          style: TextStyle(
                            fontSize: 12.0,
                            color: Colors.white,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            });
      } catch (e) {
        Get.dialog(
          AlertDialog(
            title: const Text('Requerido'),
            content: const Text('Llene los datos de facturacion'),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Cerrar'),
              ),
            ],
          ),
        );
      }
    } else {
      Get.dialog(
        AlertDialog(
          title: const Text('Requerido'),
          content: const Text('Llene los datos de facturacion'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }
}

class BoxIcon extends StatelessWidget {
  final IconData icon;
  const BoxIcon({super.key, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.0,
      height: 40.0,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Icon(icon),
    );
  }
}
