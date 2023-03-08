import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/institutions_controller.dart';

class InstitutionsView extends GetView<InstitutionsController> {
  const InstitutionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InstitutionsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'InstitutionsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
