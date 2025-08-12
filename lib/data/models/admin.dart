import 'dart:io';

class Admin {
  final int id;
  final String email;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? gender;
  String? age;
  File? imageUrl;

  Admin({
    required this.id,
    required this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.gender,
    this.age,
    this.imageUrl,
  });

  factory Admin.initial() => Admin(id: -1, email: '');

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'email': this.email,
      'firstName': this.firstName,
      'lastName': this.lastName,
      'phoneNumber': this.phoneNumber,
      'gender': this.gender,
      'age': this.age,
      'imageUrl': this.imageUrl,
    };
  }

  factory Admin.fromMap(Map<String, dynamic> map) {
    return Admin(
      id: map['id'] as int,
      email: map['email'] as String,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      phoneNumber: map['phoneNumber'] as String,
      gender: map['gender'] as String,
      age: map['age'] as String,
      imageUrl: map['imageUrl'] as File,
    );
  }
}
