import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_resource_controller.dart';

class RoomClassResourceView extends GetView<RoomClassResourceController> {
  const RoomClassResourceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RoomClassResourceView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'RoomClassResourceView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
