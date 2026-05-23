import 'package:therayu_user/models/user_profile/doctor_diagnosis_model.dart';
import 'package:therayu_user/models/user_profile/medical_report_model.dart';
import 'package:therayu_user/models/user_profile/personal_profile_model.dart';
import 'package:therayu_user/models/user_profile/progress_model.dart';
import 'package:therayu_user/models/user_profile/treatment_plan_model.dart';

class UserProfileModel {
  final String? id;
  final String? profileUrl;
  final String? name;
  final String? address;
  final double? height;
  final double? weight;
  final int? age;
  final double? bmi;

  final PersonalProfileModel? personalProfile;
  final DoctorDiagnosisModel? doctorDiagnosisModel;
  final TreatmentPlanModel? treatmentPlanModel;
  final List<MedicalReportModel>? diagnosticReports;
  final List<MedicalReportModel>? clinicalTest;
  final ProgressModel? progressModel;

  UserProfileModel({
    this.id,
    this.profileUrl,
    this.name,
    this.address,
    this.height,
    this.weight,
    this.age,
    this.bmi,

    this.personalProfile,
    this.doctorDiagnosisModel,
    this.treatmentPlanModel,
    this.diagnosticReports,
    this.clinicalTest,
    this.progressModel,
  });
}
