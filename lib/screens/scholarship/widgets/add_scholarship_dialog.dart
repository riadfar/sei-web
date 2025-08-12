import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker_web/image_picker_web.dart';

import '../../../constants.dart';
import '../../../utils/widgets.dart';

void showAddScholarshipDialog(BuildContext context) {
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final typeController = TextEditingController();
  final fundingAgencyController = TextEditingController();
  final achievedCertificateController = TextEditingController();
  final requiredDocsController = TextEditingController();
  final advantagesController = TextEditingController();
  final requiredCertsController = TextEditingController();
  final universityController = TextEditingController();
  final countryController = TextEditingController();
  final specializationController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  Uint8List? pickedImageBytes;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SizedBox(
            child: AlertDialog(
              backgroundColor: secondaryColor,
              scrollable: true,
              title: Text(
                "Add New Scholarship",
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
                      labelText: "Name",
                      icon: Icon(Icons.title, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: descController,
                      labelText: "Description",
                      icon: Icon(Icons.description, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: typeController,
                      labelText: "Type of Financing",
                      icon: Icon(Icons.star, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: fundingAgencyController,
                      labelText: "Funding Agency",
                      icon: Icon(Icons.account_balance, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: achievedCertificateController,
                      labelText: "Achieved Certificate",
                      icon: Icon(Icons.workspace_premium, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: requiredDocsController,
                      labelText: "Required Documents",
                      icon: Icon(Icons.insert_drive_file, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: advantagesController,
                      labelText: "Advantages",
                      icon: Icon(Icons.thumb_up, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: requiredCertsController,
                      labelText: "Required Certificates",
                      icon: Icon(Icons.verified, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: universityController,
                      labelText: "University",
                      icon: Icon(Icons.location_city, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: countryController,
                      labelText: "Country",
                      icon: Icon(Icons.public, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    CustomTextField(
                      textEditingController: specializationController,
                      labelText: "Specialization",
                      icon: Icon(Icons.school, color: primaryColor),
                    ),
                    SizedBox(height: defaultPadding),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: primaryColor),
                        SizedBox(width: 8),
                        TextButton(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: selectedDate,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                              builder: (context, child) {
                                return Theme(
                                  data: ThemeData.light().copyWith(
                                    primaryColor: primaryColor,
                                    colorScheme: ColorScheme.light(
                                      primary: primaryColor,
                                    ),
                                    buttonTheme: ButtonThemeData(
                                      textTheme: ButtonTextTheme.primary,
                                    ),
                                  ),
                                  child: child!,
                                );
                              },
                            );
                            if (picked != null) {
                              setState(() {
                                selectedDate = picked;
                              });
                            }
                          },
                          child: Text(
                            "Pick Submission Deadline: ${selectedDate.toLocal().toString().split(' ')[0]}",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                SizedBox(height: defaultPadding),
                Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                      ),
                      icon: Icon(Icons.save, color: Colors.white),
                      label: Text("Add", style: TextStyle(color: Colors.white)),
                      onPressed: () {
                        // TODO: Add logic to create Scholarship model and save

                        // You may now add `newScholarship` to a list or backend
                        Navigator.pop(context);
                      },
                    ),
                    SizedBox(width: 10),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      icon: Icon(Icons.close, color: Colors.white),
                      label: Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}