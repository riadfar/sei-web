import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../widgets/add_scholarship_dialog.dart';
import '../widgets/scholarship_data_table.dart';

class ScholarshipTable extends StatelessWidget {
  const ScholarshipTable({super.key});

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
                "Scholarships",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              TextButton(
                onPressed: () => showAddScholarshipDialog(context),
                child: Row(
                  children: [
                    Text(
                      "Add Scholarship",
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(width: defaultPadding),
                    Icon(Icons.add, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: ScholarshipDataTable(context: context),
          ),
        ],
      ),
    );
  }
}

