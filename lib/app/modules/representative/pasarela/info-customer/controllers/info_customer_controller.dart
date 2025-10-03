import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/pasarela/customer.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/pasarela/info-customer/widgets/loading_data.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// Controller para la gestión de información del cliente en pasarela de pagos
///
/// RESPONSABILIDADES:
/// - Cargar y guardar datos del cliente localmente (GetStorage)
/// - Validar formulario de información del cliente
/// - Persistir datos para uso en transacciones futuras
///
/// DATOS GESTIONADOS:
/// - Nombres y apellidos
/// - Cédula de identidad
/// - Email
/// - Dirección de envío
class InfoCustomerController extends GetxController {
  final _logger = Logger();

  // ════════════════════════════════════════════════════════════════════════
  // VARIABLES REACTIVAS Y CONTROLADORES
  // ════════════════════════════════════════════════════════════════════════

  final isLoading = true.obs;
  Customer? customer;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final ciController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void onInit() async {
    await getInfo();
    super.onInit();
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE CARGA Y GUARDADO
  // ════════════════════════════════════════════════════════════════════════

  /// Carga la información del cliente desde GetStorage
  ///
  /// Si existe información guardada previamente, la deserializa y
  /// llena los controladores de texto para mostrarla en el formulario
  Future<void> getInfo() async {
    try {
      final customerTemp = GlobalMemory.to.box.read("customerInfo");
      
      if (customerTemp?.isNotEmpty ?? false) {
        customer = Customer.fromJson(json.decode(customerTemp));
        
        if (customer != null) {
          firstNameController.text = customer!.first_name;
          lastNameController.text = customer!.last_name;
          ciController.text = customer!.ci;
          emailController.text = customer!.email;
          addressController.text = customer!.address;
        }
      }
    } catch (e, st) {
      if (kDebugMode) {
        _logger.e('Error cargando info de cliente', error: e, stackTrace: st);
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'load_customer_info',
        process: 'pasarela_info_cliente',
        token: Get.find<DashboardController>().modules.token,
        category: ErrorCategory.dataProcessing,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Guarda la información del cliente en GetStorage
  ///
  /// Valida que todos los campos estén completos antes de guardar.
  /// Los datos se serializan y persisten para uso en transacciones futuras.
  Future<void> saveInfo() async {
    try {
      // Validar campos
      if (!_validateFields()) {
        Get.snackbar(
          'Campos vacíos',
          'Por favor completa todos los campos del formulario',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          icon: const Icon(Icons.warning, color: Colors.white),
        );
        return;
      }

      // Mostrar loading
      showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const LoadingData(textLoading: "Guardando...");
        },
      );

      // Crear objeto Customer
      final customerSave = Customer(
        email: emailController.text.trim(),
        address: addressController.text.trim(),
        ci: ciController.text.trim(),
        first_name: firstNameController.text.trim(),
        last_name: lastNameController.text.trim(),
      );

      // Guardar en GetStorage
      GlobalMemory.to.box.write(
        "customerInfo",
        json.encode(customerSave.toJson()),
      );

      // Cerrar loading
      Get.back();

      // Mostrar confirmación
      Get.dialog(
        AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text('Guardado'),
            ],
          ),
          content: const Text('La información se guardó correctamente'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e, st) {
      // Cerrar loading si está abierto
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (kDebugMode) {
        _logger.e('Error guardando info de cliente', error: e, stackTrace: st);
      }

      await ErrorManagementHelper.reportErrorToServer(
        error: e.toString(),
        stackTrace: st.toString(),
        action: 'save_customer_info',
        process: 'pasarela_info_cliente',
        token: Get.find<DashboardController>().modules.token,
        category: ErrorCategory.dataProcessing,
      );

      Get.dialog(
        AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.error, color: Colors.red),
              SizedBox(width: 8),
              Text('Error'),
            ],
          ),
          content: const Text('No se pudo guardar la información'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('CERRAR'),
            ),
          ],
        ),
      );
    }
  }

  // ════════════════════════════════════════════════════════════════════════
  // VALIDACIÓN
  // ════════════════════════════════════════════════════════════════════════

  /// Valida que todos los campos del formulario estén completos
  bool _validateFields() {
    return firstNameController.text.trim().isNotEmpty &&
        lastNameController.text.trim().isNotEmpty &&
        ciController.text.trim().isNotEmpty &&
        emailController.text.trim().isNotEmpty &&
        addressController.text.trim().isNotEmpty;
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    ciController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
