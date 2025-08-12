import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';
import '../../../constants.dart';
import '../../../utils/widgets.dart'; // assuming this contains CustomTextField

void showAddCourseDialog(BuildContext context) {
  final nameController = TextEditingController();
  final detailsController = TextEditingController();
  final certificateController = TextEditingController();

  Uint8List? pickedImageBytes;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: secondaryColor,
            scrollable: true,
            title: Text(
              "Add New Course",
              style: TextStyle(color: Colors.white),
            ),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  if (pickedImageBytes != null)
                    Column(
                      children: [
                        Image.memory(pickedImageBytes!, height: 150),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              pickedImageBytes = null;
                            });
                          },
                          child: Text(
                            "Remove Image",
                            style: TextStyle(color: primaryColor),
                          ),
                        ),
                      ],
                    ),
                  TextButton(
                    onPressed: () async {
                      final bytes = await ImagePickerWeb.getImageAsBytes();
                      if (bytes != null) {
                        setState(() {
                          pickedImageBytes = bytes;
                        });
                      }
                    },
                    child: Text(
                      "Upload Image",
                      style: TextStyle(color: primaryColor),
                    ),
                  ),
                  SizedBox(height: defaultPadding),
                  CustomTextField(
                    textEditingController: nameController,
                    labelText: "Course Name",
                    icon: Icon(Icons.title, color: primaryColor),
                  ),
                  SizedBox(height: defaultPadding),
                  CustomTextField(
                    textEditingController: detailsController,
                    labelText: "Course Details",
                    icon: Icon(Icons.description, color: primaryColor),
                  ),
                  SizedBox(height: defaultPadding),
                  CustomTextField(
                    textEditingController: certificateController,
                    labelText: "Certificate",
                    icon: Icon(Icons.workspace_premium, color: primaryColor),
                  ),
                ],
              ),
            ),
            actions: [
              Row(
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                    ),
                    icon: Icon(Icons.save, color: Colors.white),
                    label: Text("Add", style: TextStyle(color: Colors.white)),
                    onPressed: () {
                      final String name = nameController.text.trim();
                      final String details = detailsController.text.trim();
                      final String certificate = certificateController.text.trim();
                      final String imageUrl = pickedImageBytes != null
                          ? String.fromCharCodes(pickedImageBytes!) // placeholder; replace with actual upload logic
                          : '';

                      if (name.isNotEmpty && details.isNotEmpty && certificate.isNotEmpty) {
                        // TODO: handle saving course here, e.g., update state or call backend
                        print("New course: $name, $details, $certificate");

                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Please fill all required fields")),
                        );
                      }
                    },
                  ),
                  SizedBox(width: 10),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    icon: Icon(Icons.close, color: Colors.white),
                    label: Text("Cancel", style: TextStyle(color: Colors.white)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ],
          );
        },
      );
    },
  );
}
