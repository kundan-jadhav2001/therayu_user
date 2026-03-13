import 'package:equatable/equatable.dart';

class UserProfileData extends Equatable {
  // Step 1 - Personal Information
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final DateTime? dob;
  final String? gender;
  final String? occupation;

  // Step 2 - Contact Information
  final String? addressLine1;
  final String? addressLine2;
  final int? cityId;

  // final String? pincode;
  // final String? emergencyContactName;
  // final String? emergencyContactNumber;

  // Step 3 - Medical Background / Lifestyle
  // final String? bloodGroup;
  // final double? heightCm;
  // final double? weightKg;
  // final double? bmi;
  // final String? currentMedication;
  // final String? pastSurgeries;

  const UserProfileData({
    this.firstName,
    this.middleName,
    this.lastName,
    this.dob,
    this.gender,
    this.occupation,
    this.addressLine1,
    this.addressLine2,
    this.cityId,
    // this.pincode,
    // this.emergencyContactName,
    // this.emergencyContactNumber,
    // this.bloodGroup,
    // this.heightCm,
    // this.weightKg,
    // this.bmi,
    // this.currentMedication,
    // this.pastSurgeries,
  });

  UserProfileData copyWith({
    String? firstName,
    String? middleName,
    String? lastName,
    DateTime? dob,
    String? gender,
    String? occupation,
    String? addressLine1,
    String? addressLine2,
    int? cityId,
  }) {
    return UserProfileData(
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      occupation: occupation ?? this.occupation,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      cityId: cityId ?? this.cityId,
    );
  }

  // JSON Serialization

  // Convert to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'dob': dob?.toIso8601String(),
      'sex': gender,
      'occupation': occupation,
      'profilePictureUrl': null,
      'address': {
        'addressLine1': addressLine1,
        'addressLine2': addressLine2,
        'cityId': cityId,
      },
    };
  }

  // Create from JSON response
  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      dob: json['dob'] as DateTime?,
      gender: json['sex'] as String?, // Backend uses 'sex'
      occupation: json['occupation'] as String?,
      addressLine1: json['addressLine1'] as String?,
      addressLine2: json['addressLine2'] as String?,
      cityId: json['cityId'] as int?,
    );
  }

  //helper methods

  // Calculate BMI automatically
  // double? calculateBMI() {
  //   if (heightCm != null && weightKg != null && heightCm! > 0) {
  //     final heightM = heightCm! / 100;
  //     return weightKg! / (heightM * heightM);
  //   }
  //   return null;
  // }

  // Get full name
  String? get fullName {
    final names = [
      firstName,
      middleName,
      lastName,
    ].where((name) => name != null && name.isNotEmpty).toList();
    return names.isEmpty ? null : names.join(' ');
  }

  @override
  List<Object?> get props => [
    firstName,
    middleName,
    lastName,
    dob,
    gender,
    occupation,
    addressLine1,
    addressLine2,
    cityId,
  ];
}
