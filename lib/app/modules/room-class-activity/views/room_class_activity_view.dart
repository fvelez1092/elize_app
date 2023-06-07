import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_activity_controller.dart';

class RoomClassActivityView extends GetView<RoomClassActivityController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RoomClassActivityView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'RoomClassActivityView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
