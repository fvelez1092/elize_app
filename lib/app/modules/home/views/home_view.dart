import 'package:elize_app/app/data/global_memory.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HomeView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          GlobalMemory.to.representative.estudiante,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
