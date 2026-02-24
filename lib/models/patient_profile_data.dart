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

  // JSON Serialization
  
  // Convert to JSON for API requests
  Map<String, dynamic> toJson() {
    return {
      if (firstName != null) 'firstName': firstName,
      if (middleName != null && middleName!.isNotEmpty) 'middleName': middleName,
      if (lastName != null) 'lastName': lastName,
      if (age != null) 'age': age,
      if (gender != null) 'gender': gender, 
      if (profileImagePath != null && profileImagePath!.isNotEmpty) 
        'profileImageUrl': profileImagePath, 
      if (phoneNumber != null && phoneNumber!.isNotEmpty) 'phoneNumber': phoneNumber,
      if (emailId != null && emailId!.isNotEmpty) 'emailId': emailId,
      if (address != null && address!.isNotEmpty) 'address': address,
      if (emergencyContactName != null && emergencyContactName!.isNotEmpty) 
        'emergencyContactName': emergencyContactName,
      if (emergencyContactNumber != null && emergencyContactNumber!.isNotEmpty) 
        'emergencyContactNumber': emergencyContactNumber,
      if (bloodGroup != null && bloodGroup!.isNotEmpty) 'bloodGroup': bloodGroup,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (bmi != null) 'bmi': bmi,
      if (currentMedication != null && currentMedication!.isNotEmpty) 
        'currentMedication': currentMedication,
      if (pastSurgeries != null && pastSurgeries!.isNotEmpty) 
        'pastSurgeries': pastSurgeries,
    };
  }

  // Create from JSON response
  factory PatientProfileData.fromJson(Map<String, dynamic> json) {
    return PatientProfileData(
      firstName: json['firstName'] as String?,
      middleName: json['middleName'] as String?,
      lastName: json['lastName'] as String?,
      age: json['age'] as int?,
      gender: json['sex'] as String?, // Backend uses 'sex'
      profileImagePath: json['profileImageUrl'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      emailId: json['emailId'] as String?,
      address: json['address'] as String?,
      emergencyContactName: json['emergencyContactName'] as String?,
      emergencyContactNumber: json['emergencyContactNumber'] as String?,
      bloodGroup: json['bloodGroup'] as String?,
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      bmi: (json['bmi'] as num?)?.toDouble(),
      currentMedication: json['currentMedication'] as String?,
      pastSurgeries: json['pastSurgeries'] as String?,
    );
  }

  //helper methods

  // Calculate BMI automatically
  double? calculateBMI() {
    if (heightCm != null && weightKg != null && heightCm! > 0) {
      final heightM = heightCm! / 100;
      return weightKg! / (heightM * heightM);
    }
    return null;
  }

  // Get full name
  String? get fullName {
    final names = [firstName, middleName, lastName]
        .where((name) => name != null && name.isNotEmpty)
        .toList();
    return names.isEmpty ? null : names.join(' ');
  }

  // Check if profile is complete
  bool get isComplete {
    return firstName != null &&
        lastName != null &&
        age != null &&
        gender != null &&
        phoneNumber != null &&
        emailId != null;
  }

  @override
  String toString() {
    return 'PatientProfileData(name: $fullName, age: $age, gender: $gender)';
  }
}