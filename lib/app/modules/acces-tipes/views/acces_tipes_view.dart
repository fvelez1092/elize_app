import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/acces_tipes_controller.dart';

class AccesTipesView extends GetView<AccesTipesController> {
  const AccesTipesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AccesTipesView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AccesTipesView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
