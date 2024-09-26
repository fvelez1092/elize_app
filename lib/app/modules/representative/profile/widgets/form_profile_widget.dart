import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/profile/controllers/profile_controller.dart';
import 'package:elize/app/modules/representative/profile/widgets/text_field_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormProfileWidget extends StatelessWidget {
  FormProfileWidget({super.key});
  final _formKey = GlobalKey<FormState>();
  final controller = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // const Text(
          //   "Nombre",
          //   style: TextStyle(fontSize: 14, color: ColorsApp.black),
          //   textAlign: TextAlign.left,
          // ),
          const Text("Cédula: ",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ColorsApp.titleDrawer),
              textAlign: TextAlign.start),
          const SizedBox(height: 5),
          Text(controller.profile?.cedula ?? "",
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ColorsApp.titleDrawer),
              textAlign: TextAlign.start),
          const SizedBox(height: 10),
          InputFormWidget(controller: controller.namesController, label: "Nombre:"),
          const SizedBox(height: 10),
          InputFormWidget(controller: controller.lastNamepatherController, label: "Apellido Paterno:"),
          const SizedBox(height: 10),
          InputFormWidget(controller: controller.lastNameMotherController, label: "Apellido Materno:"),
          const SizedBox(height: 10),
          InputFormWidget(controller: controller.emailController, label: "Correo Electrónico:"),
          const SizedBox(height: 10),
          InputFormWidget(
            controller: controller.phoneController,
            label: "Teléfono:",
            isrequired: false,
          ),
          const SizedBox(height: 10),
          InputFormWidget(
            controller: controller.addressController,
            label: "Dirección:",
            isrequired: false,
          ),
          const SizedBox(height: 10),
          if (!GlobalMemory.to.isStudent)
            MyButtonWidget(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    await controller.setProfile();
                    // aquí puedes enviar los datos del formulario a tu API o hacer lo que necesites con ellos
                  }
                },
                text: "Actualizar")
        ],
      ),
    );
  }
}
