import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/info_customer_controller.dart';

/// Vista de informacion del cliente para facturacion
///
/// Formulario para capturar y validar datos del cliente
/// necesarios para procesar el pago:
/// - Nombres y apellidos
/// - Cedula/identificacion
/// - Email
/// - Direccion
///
/// Los datos se guardan en GetStorage para reutilizacion
/// en futuras transacciones.
class InfoCustomerView extends GetView<InfoCustomerController> {
  const InfoCustomerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Informacion de cliente"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Obx(
              () => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20.0,
                          ),
                          const Text(
                            "Datos de facturacion",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 20.0,
                          ),
                          _item(
                              controller: controller.firstNameController,
                              icon: Icons.account_circle_outlined,
                              hintText: controller.customer?.first_name ?? "nombre"),
                          const SizedBox(
                            height: 20.0,
                          ),
                          _item(
                              controller: controller.lastNameController,
                              icon: Icons.account_circle_outlined,
                              hintText: controller.customer?.last_name ?? "Apellido"),
                          const SizedBox(
                            height: 20.0,
                          ),
                          _item(
                              controller: controller.emailController,
                              icon: Icons.email_outlined,
                              hintText: controller.customer?.email ?? "Email"),
                          const SizedBox(
                            height: 20.0,
                          ),
                          _item(
                              controller: controller.addressController,
                              icon: Icons.home_filled,
                              hintText: controller.customer?.address ?? "Direccion"),
                          const SizedBox(
                            height: 20.0,
                          ),
                          _item(
                              controller: controller.ciController,
                              icon: Icons.perm_identity_outlined,
                              hintText: controller.customer?.ci ?? "Cedula"),
                          const SizedBox(
                            height: 20.0,
                          ),
                          MaterialButton(
                            onPressed: controller.saveInfo,
                            color: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: const Text(
                              "Guardar",
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
            )),
      ),
    );
  }

  _item({required TextEditingController controller, required IconData icon, required String hintText}) => TextField(
        controller: controller,
        decoration: InputDecoration(prefixIcon: Icon(icon), hintText: hintText),
      );
}
