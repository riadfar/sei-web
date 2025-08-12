import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../utils/widgets.dart';

void showAddLevelDialog(BuildContext context) {
  final nameController = TextEditingController();
  final teacherController = TextEditingController();
  final descriptionController = TextEditingController();
  final seatsNumController = TextEditingController();

  String selectedStatus = "Enrolling";
  List<String> selectedDays = [];
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  DateTime? selectedDate;

  showDialog(
    context: context,
    builder: (context) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: primaryColor,
            onPrimary: secondaryColor,
            onSurface: Colors.black,
          ),
        ),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Add New Level", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),

                    CustomTextField(
                      textEditingController: nameController,
                      labelText: "Name",
                      icon: Icon(Icons.text_fields),
                    ),

                    const SizedBox(height: 12),
                    CustomTextField(
                      textEditingController: teacherController,
                      labelText: "Teacher",
                      icon: Icon(Icons.person),
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      textEditingController: seatsNumController,
                      labelText: "Seats Number",
                      icon: Icon(Icons.event_seat),
                    ),
                    const SizedBox(height: 20),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Status", style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    Wrap(
                      spacing: 8,
                      children: ["Enrolling", "Full", "Starting Soon", "Coming Soon"].map((status) {
                        final isSelected = selectedStatus == status;
                        return ChoiceChip(
                          label: Text(status),
                          selected: isSelected,
                          selectedColor: primaryColor,
                          onSelected: (_) => setState(() => selectedStatus = status),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Select Days", style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    Wrap(
                      spacing: 8,
                      children: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"].map((day) {
                        final isSelected = selectedDays.contains(day);
                        return FilterChip(
                          label: Text(day),
                          selected: isSelected,
                          selectedColor: primaryColor.withOpacity(0.7),
                          onSelected: (val) {
                            setState(() {
                              if (val) {
                                selectedDays.add(day);
                              } else {
                                selectedDays.remove(day);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Choose Time", style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                            if (picked != null) {
                              setState(() => startTime = picked);
                            }
                          },
                          icon: Icon(Icons.play_arrow, color: Colors.white),
                          label: Text("Start Time", style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                        ),
                        const SizedBox(width: 8),
                        if (startTime != null)
                          Text(startTime!.format(context), style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                            if (picked != null) {
                              setState(() => endTime = picked);
                            }
                          },
                          icon: Icon(Icons.stop, color: Colors.white),
                          label: Text("End Time", style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                        ),
                        const SizedBox(width: 8),
                        if (endTime != null)
                          Text(endTime!.format(context), style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),

                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Start Date", style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            final pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (pickedDate != null) {
                              setState(() => selectedDate = pickedDate);
                            }
                          },
                          icon: Icon(Icons.calendar_today, color: Colors.white),
                          label: Text("Pick Date", style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                        ),
                        const SizedBox(width: 12),
                        if (selectedDate != null)
                          Text("${selectedDate!.toLocal().toString().split(" ")[0]}",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),

                    const SizedBox(height: 20),
                    CustomTextField(
                      textEditingController: descriptionController,
                      labelText: "Description",
                      icon: Icon(Icons.description),
                    ),

                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cancel"),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () {
                            final timeStr = startTime != null && endTime != null
                                ? "${startTime!.format(context)} - ${endTime!.format(context)}"
                                : "";

                            final finalDays = selectedDays.join(", ");
                            final finalStartAt = selectedDate?.toIso8601String().split("T")[0] ?? "";

                            print("NEW LEVEL DATA:");
                            print("Name: ${nameController.text}");
                            print("Teacher: ${teacherController.text}");
                            print("Status: $selectedStatus");
                            print("Time: $finalDays ($timeStr)");
                            print("Start At: $finalStartAt");
                            print("Description: ${descriptionController.text}");

                            Navigator.pop(context);
                          },
                          child: Text("Add", style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      );
    },
  );
}
