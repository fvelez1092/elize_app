import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/period_controller.dart';

class PeriodView extends GetView<PeriodController> {
  const PeriodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PeriodView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PeriodView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
