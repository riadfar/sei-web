import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../data/models/scholarship.dart';
import '../screens/Scholarship_details_screen.dart';

class ScholarshipDataTable extends StatelessWidget {
  final BuildContext context;

  const ScholarshipDataTable({
    super.key,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return DataTable(
      showCheckboxColumn: false,
      columnSpacing: defaultPadding,
      columns: const [
        DataColumn(label: Text("ID")),
        DataColumn(label: Text("Name")),
        DataColumn(label: Text("University")),
        DataColumn(label: Text("Country")),
      ],
      rows: List.generate(
        dummyScholarships.length,
            (index) =>
            scholarshipDataRow(context, dummyScholarships[index]),
      ),
    );
  }
  DataRow scholarshipDataRow(BuildContext context, Scholarship scholarship) {
    return DataRow(
      onSelectChanged: (_) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ScholarshipDetailsScreen(scholarship: scholarship),
          ),
        );
      },
      cells: [
        DataCell(Text("${scholarship.id}")),
        DataCell(Text(scholarship.name)),
        DataCell(Text(scholarship.university)),
        DataCell(Text(scholarship.country)),
      ],
    );
  }
}
