import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_event.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_state.dart';
import 'package:therayu_user/models/user_profile/doctor_diagnosis_model.dart';
import 'package:therayu_user/models/user_profile/medical_report_model.dart';
import 'package:therayu_user/models/user_profile/personal_profile_model.dart';
import 'package:therayu_user/models/user_profile/progress_model.dart';
import 'package:therayu_user/models/user_profile/treatment_plan_model.dart';
import 'package:therayu_user/models/user_profile/user_profile_model.dart';
import 'package:therayu_user/services/api_service.dart';
import 'package:therayu_user/services/appointment_service.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final ApiService _apiService = ApiService();
  UserProfileBloc() : super(UserProfileInitial()) {
    on<LoadUserProfileData>(_onLoadUserProfileData);
  }
  Future<void> _onLoadUserProfileData(
    UserProfileEvent event,
    Emitter<UserProfileState> emit,
  ) async {
    emit(UserProfileLoading());
    try {
      final Map<String, dynamic> personalProfileResponse = await _apiService
          .getUserProfile(await AppointmentService().getUserId());
      final userProfile = UserProfileModel(
        id: personalProfileResponse["id"].toString(),
        personalProfile: PersonalProfileModel(
          visitsDone: personalProfileResponse["totalVisits"],
          lastVisit: personalProfileResponse["lastVisit"] != null
              ? DateTime.parse(personalProfileResponse["lastVisit"])
              : DateTime(2025),
          healthSummary: HealthSummaryModel(
            issue: personalProfileResponse["issues"].toString(),
            lifeStyle: personalProfileResponse["lifestyle"].toString(),
            minSleep: personalProfileResponse["sleep"],
            maxSleep: personalProfileResponse["sleep"],
          ),
          reports: (personalProfileResponse["reports"] as List)
              .map((report) => ProfileReportModel(date: report["reportDate"]))
              .toList(),
        ),
      );
      emit(UserProfileLoaded(userProfile));
    } catch (e) {
      emit(UserProfileError(e.toString()));
    }
  }
}

final mockUserProfile = UserProfileModel(
  id: "3",
  profileUrl: "https://example.com/profile.jpg",
  name: "Marie John Doe",
  address: "Mumbai, India, PT-10245",
  height: 164,
  weight: 64,
  age: 52,
  bmi: 22.1,

  personalProfile: PersonalProfileModel(
    visitsDone: 18,
    lastVisit: DateTime(2025, 8, 8),
    healthRating: 4.5,
    healthSummary: HealthSummaryModel(
      issue: "Lower back pain, mild scoliosis",
      allergies: "Penicillin",
      medications: "Vitamin D supplements",
      lifeStyle: "Moderate activity, vegetarian diet",
      minSleep: 7,
      maxSleep: 8,
    ),
    reports: [
      ProfileReportModel(
        date: DateTime(2025, 4, 10),
        file: "MRI_Lumbar_Spine_150ct2025.pdf",
      ),
      ProfileReportModel(
        date: DateTime(2025, 3, 10),
        file: "MRI_Lumbar_Spine_150mar2025.pdf",
      ),
    ],
  ),

  doctorDiagnosisModel: DoctorDiagnosisModel(
    diagnosisSummary: DiagnosisSummaryModel(
      condition: "Lumbar Muscle Strain",
      affectedArea: "Lower back (L3-L5)",
      severity: "Mild to Moderate",
      duration: 2,
      probableCause: "Prolonged sitting posture, weak core muscles",
    ),
    doctor: DoctorWithIdNameModel(
      id: "DR-001",
      doctorName: "Dr. John Doe",
      speciality: "Orthopedic Physiotherapist",
      profileUrl: "https://example.com/doctor.jpg",
    ),
    prescribedMedicines: [
      MedicineModel(name: "Paracetamol 500mg", xTimes: 2, xDays: 3),
      MedicineModel(name: "Muscle Relaxant", xTimes: 1, xDays: 5),
    ],
  ),

  treatmentPlanModel: TreatmentPlanModel(
    consultingDoctor: "Dr. R. Sharma",
    physiotherapist: "Arti Deshmukh",
    mode: "InPerson + VideoSession",
    duration: Duration(days: 42), // weeks
    frequency: 3, // sessions/week
    reviewDate: DateTime(2025, 11, 10),
    tip:
        "Add gentle stretching after every session to reduce muscle tightness.",

    treatmentSessions: [
      TreatmentSessionModel(
        focusArea: "Mobility",
        keyExercise: "Cat-Cow, Pelvic Tilt, Child's Pose",
        duration: 20,
        progress: 0.7,
      ),
      TreatmentSessionModel(
        focusArea: "Core Strength",
        keyExercise: "Plank Hold, Bird Dog",
        duration: 25,
        progress: 0.4,
      ),
    ],

    exerciseAllotted: [
      ExerciseModel(
        exercise: "Neck Flexion Stretch",
        duration: "10",
        reps: "3 Reps",
      ),
      ExerciseModel(exercise: "Back Extension", duration: "15", reps: "4 Reps"),
    ],
  ),

  diagnosticReports: [
    MedicalReportModel(
      type: "MRI Scan - Lumbar Spine",
      reportedBy: "Dr. N. Menon (Radiologist)",
      date: DateTime(2025, 10, 15),
      file: "MRI_Lumbar_Spine_150ct2025.pdf",
    ),
  ],

  clinicalTest: [
    MedicalReportModel(
      type: "Blood Test - General Health Panel",
      reportedBy: "XYZ Labs & Scans",
      date: DateTime(2025, 10, 18),
      file: "Blood_Test_Report_18Oct2025.pdf",
    ),
  ],
  progressModel: ProgressModel(
    exerciseAllotted: 10,
    exerciseDone: 8,
    pastPain: 8,
    presentPain: 4,
    pastMobility: 0.75,
    presentMobility: 0.80,
    pastForwardBend: 60,
    presentForwardBend: 75,
    pastBackwardBend: 8,
    presentBackwardBend: 10,
    progress: "Awareness Improved",
    functionActivity: "Smooth transitions (sit to stand)",
    focus: "Core strengthening & mobility",
    improvement: "Better lumbar control, less stiffness",
  ),
);
