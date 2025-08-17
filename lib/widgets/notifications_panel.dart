import 'package:flutter/material.dart';

class NotificationsPanel extends StatelessWidget {
  const NotificationsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Notifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ListTile(
              leading: CircleAvatar(child: Icon(Icons.person_add_alt_1_rounded)),
              title: Text("New Patient"),
              subtitle: Text("Matthew Owens"),
            ),
            Divider(),
            ListTile(
              leading: CircleAvatar(backgroundColor: Colors.redAccent, child: Icon(Icons.warning_amber_rounded)),
              title: Text("Urgent: Abnormal ECG"),
              subtitle: Text("Kristin Jacobs"),
            ),
          ],
        ),
      ),
    );
  }
}