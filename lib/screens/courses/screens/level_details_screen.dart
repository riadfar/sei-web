import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../data/models/level.dart';
import '../../../utils/widgets.dart';
import '../widgets/edit_level_dialog.dart';
import '../widgets/level_detail_row.dart';

class LevelDetailsScreen extends StatelessWidget {
  final Level level;

  const LevelDetailsScreen({super.key, required this.level});

  Widget buildSectionDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Divider(thickness: 1.2, color: secondaryColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              level.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "Level ID: ${level.id}",
              style: TextStyle(color: Colors.grey[600]),
            ),
            buildSectionDivider(),
            LevelDetailRow(
              label: "Course ID",
              value: "${level.courseId}",
              icon: Icons.class_,
            ),
            LevelDetailRow(
              label: "Teacher",
              value: level.teacher,
              icon: Icons.person,
            ),
            LevelDetailRow(
              label: "Status",
              value: level.status,
              icon: Icons.check_circle,
              iconColor: level.status.toLowerCase() == "Starting soon"
                  ? Colors.green
                  : Colors.orange,
            ),
            buildSectionDivider(),
            LevelDetailRow(
              label: "Seats Number",
              value: "${level.seatsNum}",
              icon: Icons.event_seat,
            ),
            LevelDetailRow(
              label: "Time",
              value: level.time,
              icon: Icons.access_time,
            ),
            LevelDetailRow(
              label: "Start Date",
              value: level.startAt,
              icon: Icons.date_range,
            ),
            buildSectionDivider(),
            Text(
              "Description",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 6),
            Text(level.description, style: TextStyle(fontSize: 15)),
            const SizedBox(height: 32), // Some breathing space at the bottom
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    showEditLevelDialog(context, level);
                  },
                  icon: Icon(Icons.edit, color: Colors.white),
                  label: Text(
                    "Edit Level",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 32,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.delete),
                  label: Text("Delete"),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: secondaryColor,
                        title: Text(
                          "Delete Level",
                          style: TextStyle(color: Colors.white),
                        ),
                        content: Text(
                          "Are you sure you want to delete this level?",
                          style: TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(
                              "Cancel",
                              style: TextStyle(color: primaryColor),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              // TODO: Hook your delete logic here
                            },
                            child: Text(
                              "Delete",
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
