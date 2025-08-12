import 'package:flutter/material.dart';
import '../../../data/models/scholarship.dart';
import '../../../constants.dart';
import '../widgets/detail_scholarship_item.dart';
import '../widgets/edit_scholarship_dialog.dart';

class ScholarshipDetailsScreen extends StatelessWidget {
  final Scholarship scholarship;

  const ScholarshipDetailsScreen({super.key, required this.scholarship});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: SizedBox(
          child: Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Banner
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Image.asset(
                        "assets/images/1.jpg",
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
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
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Text(
                          scholarship.university,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: accColor,
                            shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: defaultPadding),

                // Description
                Text(
                  scholarship.desc,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: defaultPadding),

                DetailScholarshipItem(icon:Icons.public,label:  "Country", value: scholarship.country),
                DetailScholarshipItem(icon:Icons.school,label:  "Specialization", value: scholarship.specialization),
                DetailScholarshipItem(icon:Icons.star, label: "Type of Financing", value: scholarship.typeOfFinancing),
                DetailScholarshipItem(icon:Icons.business,label:  "Funding Agency",value:  scholarship.fundingAgency),
                DetailScholarshipItem(icon:Icons.workspace_premium,label:  "Achieved Certificate",value:  scholarship.achievedCertificate),
                DetailScholarshipItem(icon:Icons.description, label: "Required Documents",value:  scholarship.requiredDocuments),
                DetailScholarshipItem(icon:Icons.thumb_up,label:  "Advantages",value:  scholarship.advantages),
                DetailScholarshipItem(icon:Icons.verified,label:  "Required Certificates",value:  scholarship.requiredCertificates),
                DetailScholarshipItem(icon:Icons.access_time,label:  "Submission Deadline",value:  scholarship.submissionTime),

                const SizedBox(height: defaultPadding),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: Icon(Icons.edit),
                      label: Text("Edit"),
                      onPressed: () => showEditScholarshipDialog(context, scholarship),
                    ),
                    SizedBox(width: 16),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: Icon(Icons.delete),
                      label: Text("Delete"),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: secondaryColor,
                            title: Text("Delete Scholarship", style: TextStyle(color: Colors.white)),
                            content: Text(
                              "Are you sure you want to delete this scholarship?",
                              style: TextStyle(color: Colors.white70),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Cancel", style: TextStyle(color: primaryColor)),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  // TODO: Hook your delete logic here
                                },
                                child: Text("Delete", style: TextStyle(color: Colors.redAccent)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
