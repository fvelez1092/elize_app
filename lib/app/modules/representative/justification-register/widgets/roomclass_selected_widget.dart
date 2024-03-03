import 'package:elize/app/modules/representative/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:flutter/material.dart';
class RoomClassSelectedWidget extends StatelessWidget {
  const RoomClassSelectedWidget({super.key, required this.roomclass});
  final Map <String, dynamic> roomclass;

  @override
  Widget build(BuildContext context) {
    return ShadeContainerWidget(text: roomclass['name']);
  }
}