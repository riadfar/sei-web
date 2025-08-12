import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants.dart';
import '../../logic/cubits/data_table/data_table_cubit.dart';
import '../courses/screens/courses_screen.dart';
import '../news/screens/news_screen.dart';
import '../scholarship/screens/scholarship_screen.dart';
import 'header.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        primary: false,
        padding: EdgeInsets.all(defaultPadding),
        child: Column(
          children: [
            Header(),
            SizedBox(height: defaultPadding),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    children: [
                      // MyFiles(),
                      SizedBox(height: defaultPadding),
                      BlocBuilder<DataTableCubit, DataTableState>(
                        builder: (context, state) {
                          return TableView();
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(width: defaultPadding),
                // On Mobile means if the screen is less than 850 we don't want to show it
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TableView extends StatelessWidget {
  const TableView({super.key});

  @override
  Widget build(BuildContext context) {
    DataTableCubit tableCubit = BlocProvider.of<DataTableCubit>(context);
    switch (tableCubit.state.tableContent) {
      case "Courses":
        print(tableCubit.state.tableContent);
        return CourseTable();
      case "Scholarship":
        print(tableCubit.state.tableContent);
        return ScholarshipTable();
      case "News":
        print(tableCubit.state.tableContent);
        return NewsScreen();
    }
    return CircularProgressIndicator();
  }
}
