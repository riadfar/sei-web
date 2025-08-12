import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../data/models/course.dart';
import '../../../data/models/level.dart';
import '../screens/course_details_screen.dart';

class CourseDataTable extends StatelessWidget {
  const CourseDataTable({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      showCheckboxColumn: false,
      columnSpacing: defaultPadding,
      columns: const [
        DataColumn(label: Text("ID")),
        DataColumn(label: Text("Name")),
        DataColumn(label: Text("Certificate")),
      ],
      rows: List.generate(
        dummyCourses.length,
            (index) => courseDataRow(context, dummyCourses[index]),
      ),
    );
  }
  DataRow courseDataRow(BuildContext context, Course course) {
    return DataRow(
      onSelectChanged: (_) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailsScreen(course: course,levels: dummyLevels,),
          ),
        );
      },
      cells: [
        DataCell(Text("${course.id}")),
        DataCell(Text(course.name)),
        DataCell(Text(course.certificate)),
      ],
    );
  }
}
