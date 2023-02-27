import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardRepresentateWidget extends StatelessWidget {
  const CardRepresentateWidget({
    super.key,
    required this.names,
    required this.course,
    // required this.onTap,
  });
  final String names;
  final String course;
  // final Function onTap ;

  @override
  Widget build(BuildContext context) {
    return Container(
        // width: 100,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        // height: 100,
        margin: EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Get.theme.colorScheme.onBackground,
          // color: Get.theme.colorScheme.onBackground,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              radius: 25,
              child: Icon(
                Icons.person,
                color: Get.theme.colorScheme.primary,
                size: 30,
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nombres:',
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(names, style: TextStyle(fontSize: 12)),
                SizedBox(
                  height: 5,
                ),
                Text(
                  'Curso:',
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(course, style: TextStyle(fontSize: 12)),
              ],
            )
          ],
        ));
  }
}
