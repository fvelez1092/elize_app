import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_home_controller.dart';

class RoomClassHomeView extends GetView<RoomClassHomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RoomClassHomeView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'RoomClassHomeView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
