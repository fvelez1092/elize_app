import 'package:flutter/material.dart';

newAttendanceModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 300,
        color: Colors.white,
        child: Column(
          children: [
            const Text('New Attendance'),
            const SizedBox(height: 20),
            const Text('Select the students that are present'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    },
  );
}
