import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../constants.dart';
import '../../../logic/cubits/data_table/data_table_cubit.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({
    super.key,
  });

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  String selectedMenu = "Employees"; // Keep track of selected menu item

  @override
  Widget build(BuildContext context) {
    DataTableCubit dataTableCubit = BlocProvider.of<DataTableCubit>(context);
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: SizedBox(
                child: Image.asset("assets/images/logo.png")),
          ),
          DrawerListTile(
            title: "Courses",
            pngPath: "assets/icons/courses.png",
            isSelected: selectedMenu == "Courses",
            press: () {
              setState(() {
                selectedMenu = "Courses";
              });
              dataTableCubit.changeTable("Courses");
              dataTableCubit.changeSearch(true);
              print(dataTableCubit.state.tableContent);
            },
          ),
          DrawerListTile(
            title: "Scholarship",
            pngPath: "assets/icons/scholarship.png",
            isSelected: selectedMenu == "Scholarship",
            press: () {
              setState(() {
                selectedMenu = "Scholarship";
              });
              dataTableCubit.changeTable("Scholarship");
              dataTableCubit.changeSearch(false);
            },
          ),
          DrawerListTile(
            title: "News",
            pngPath: "assets/icons/news.png",
            isSelected: selectedMenu == "News",
            press: () {
              setState(() {
                selectedMenu = "News";
              });
              dataTableCubit.changeTable("News");
              dataTableCubit.changeSearch(false);
            },
          ),

          DrawerListTile(
            title: "Logout",
            pngPath: "assets/icons/logout.png",
            isSelected: false, // Logout shouldn't be highlighted
            press: () {
              dataTableCubit.state.copyWith(tableContent: "Employees");
            },
          ),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.pngPath,
    required this.press,
    required this.isSelected,
  }) : super(key: key);

  final String title, pngPath;
  final VoidCallback press;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      horizontalTitleGap: 0.0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ImageIcon(
          AssetImage(pngPath),
          color: isSelected ? accColor : Colors.white54,
          size: isSelected ? 30.0 : 24.0, // Increase size when selected
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? accColor : Colors.white54,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: isSelected ? 18.0 : 16.0, // Increase font size when selected
        ),
      ),
    );
  }
}
