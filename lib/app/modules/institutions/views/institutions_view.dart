import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/institutions_controller.dart';

class InstitutionsView extends GetView<InstitutionsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('InstitutionsView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'InstitutionsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
