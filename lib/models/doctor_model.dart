import 'package:therayu_user/models/clinic_model.dart';
import 'package:therayu_user/models/education_model.dart';
import 'package:therayu_user/models/experience_model.dart';
import 'package:therayu_user/models/licensing_model.dart';
import 'package:therayu_user/models/review_model.dart';

class DoctorModel {
  // personal
  final String id;
  final String firstName;
  final String middleName;
  final String lastName;
  final String aboutMe;

  // professional
  final String speciality;
  final int noOfPatients;
  final int experienceInYear;
  final double rating;
  final List<ReviewModel> reviews;

  // overview
  final List<ExperienceModel> experiences;
  final List<ClinicModel> clinics;
  final List<EducationModel> educations;
  final List<LicensingModel> licenses;

  DoctorModel({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.aboutMe,
    this.speciality = "Orthopedic Physiotherapist",
    required this.noOfPatients,
    required this.experienceInYear,
    required this.rating,
    required this.reviews,
    required this.experiences,
    required this.clinics,
    required this.educations,
    required this.licenses,
  });
}
