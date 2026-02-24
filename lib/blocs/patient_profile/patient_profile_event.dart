import 'package:therayu_user/models/patient_profile_data.dart';

abstract class PatientProfileEvent {}

// Step 1 - Personal Information
class UpdatePersonalInfo extends PatientProfileEvent {
  final PatientProfileData personalData;
  UpdatePersonalInfo(this.personalData);
}

// Step 2 - Contact Information
class UpdateContactInfo extends PatientProfileEvent {
  final PatientProfileData contactData;
  UpdateContactInfo(this.contactData);
}

// Step 3 - Medical Background
class UpdateMedicalInfo extends PatientProfileEvent {
  final PatientProfileData medicalData;
  UpdateMedicalInfo(this.medicalData);
}

// Navigation
class GoToStep extends PatientProfileEvent {
  final int stepIndex;
  GoToStep(this.stepIndex);
}

// Profile Image
class UpdateProfileImage extends PatientProfileEvent {
  final String imagePath;
  UpdateProfileImage(this.imagePath);
}

// Submit Profile
class SubmitProfile extends PatientProfileEvent {}