import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../widgets/add_course_dialog.dart';
import '../widgets/course_data_table.dart';

class CourseTable extends StatelessWidget {
  const CourseTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Courses",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextButton(
                onPressed: () {
                  showAddCourseDialog(context);
                },
                child: Row(
                  children: [
                    Text(
                      "Add Course",
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(width: defaultPadding),
                    Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: CourseDataTable(),
          ),
        ],
      ),
    );
  }
}






