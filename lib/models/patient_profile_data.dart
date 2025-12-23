class PatientProfileData {
  // Step 1 - Personal Information
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final int? age;
  final String? gender;
  final String? profileImagePath;

  // Step 2 - Contact Information
  final String? phoneNumber;
  final String? emailId;
  final String? address;
  final String? emergencyContactName;
  final String? emergencyContactNumber;

  // Step 3 - Medical Background / Lifestyle
  final String? bloodGroup;
  final double? heightCm;
  final double? weightKg;
  final double? bmi;
  final String? currentMedication;
  final String? pastSurgeries;

  const PatientProfileData({
    this.firstName,
    this.middleName,
    this.lastName,
    this.age,
    this.gender,
    this.profileImagePath,
    this.phoneNumber,
    this.emailId,
    this.address,
    this.emergencyContactName,
    this.emergencyContactNumber,
    this.bloodGroup,
    this.heightCm,
    this.weightKg,
    this.bmi,
    this.currentMedication,
    this.pastSurgeries,
  });

  PatientProfileData copyWith({
    String? firstName,
    String? middleName,
    String? lastName,
    int? age,
    String? gender,
    String? profileImagePath,
    String? phoneNumber,
    String? emailId,
    String? address,
    String? emergencyContactName,
    String? emergencyContactNumber,
    String? bloodGroup,
    double? heightCm,
    double? weightKg,
    double? bmi,
    String? currentMedication,
    String? pastSurgeries,
  }) {
    return PatientProfileData(
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      emailId: emailId ?? this.emailId,
      address: address ?? this.address,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactNumber: emergencyContactNumber ?? this.emergencyContactNumber,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      bmi: bmi ?? this.bmi,
      currentMedication: currentMedication ?? this.currentMedication,
      pastSurgeries: pastSurgeries ?? this.pastSurgeries,
    );
  }

  // Helper: Calculate BMI automatically
  double? calculateBMI() {
    if (heightCm != null && weightKg != null && heightCm! > 0) {
      final heightM = heightCm! / 100;
      return weightKg! / (heightM * heightM);
    }
    return null;
  }

  // Helper: Get full name
  String? get fullName {
    final names = [firstName, middleName, lastName]
        .where((name) => name != null && name.isNotEmpty)
        .toList();
    return names.isEmpty ? null : names.join(' ');
  }
}