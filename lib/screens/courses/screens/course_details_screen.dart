import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../data/models/course.dart';
import '../../../data/models/level.dart';
import '../widgets/add_level_dialog.dart';
import 'level_details_screen.dart';

class CourseDetailsScreen extends StatelessWidget {
  final Course course;
  final List<Level> levels;

  const CourseDetailsScreen({
    super.key,
    required this.course,
    required this.levels,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  // Course Image Background
                  Image.asset(
                    "assets/images/1.jpg",
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 200,
                      width: double.infinity,
                      color: Colors.grey[300],
                      child: Icon(Icons.broken_image, size: 50),
                    ),
                  ),
                  // Gradient Overlay
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black87, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  // Course Info (positioned at bottom-left)
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ID: ${course.id}",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                            shadows: [
                              Shadow(blurRadius: 10, color: Colors.black),
                            ],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          course.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: accColor, // or primaryColor
                            shadows: [
                              Shadow(blurRadius: 10, color: Colors.black),
                            ],
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Certificate: ${course.certificate}",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            shadows: [
                              Shadow(blurRadius: 8, color: Colors.black),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: defaultPadding),

            // Course Details below the image
            Text(
              course.details,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 24),

            // Levels List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Course Levels",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: ()  => showAddLevelDialog(context),
                  child: Row(
                    children: [
                      Text("Add Level", style: TextStyle(color: Colors.white)),
                      SizedBox(width: defaultPadding),
                      Icon(Icons.add, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: secondaryColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: levels.length,
                separatorBuilder: (_, __) => Divider(height: 1),
                itemBuilder: (context, index) {
                  final level = levels[index];
                  return ListTile(
                    title: Text("${level.name}"),
                    subtitle: Text("Status: ${level.status}"),
                    leading: CircleAvatar(
                      backgroundColor: Colors.black87,
                      child: Text(
                        "${level.id}",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LevelDetailsScreen(level: level),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
