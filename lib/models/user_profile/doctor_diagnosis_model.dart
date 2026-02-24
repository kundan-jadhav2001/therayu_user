class DoctorDiagnosisModel {
  final DiagnosisSummaryModel diagnosisSummary;
  final DoctorWithIdNameModel doctor;
  final List<MedicineModel> prescribedMedicines;
  DoctorDiagnosisModel({required this.diagnosisSummary, required this.doctor, required this.prescribedMedicines});
}

class DiagnosisSummaryModel {
  final String condition;
  final String affectedArea;
  final String severity;
  final int duration; // in month
  final String probableCause;


  DiagnosisSummaryModel({
    required this.condition,
    required this.affectedArea,
    required this.severity,
    required this.duration,
    required this.probableCause,
  });
}

class DoctorWithIdNameModel {
  final String id;
  final String doctorName;
  final String speciality;
  final String profileUrl;

  DoctorWithIdNameModel({
    required this.id,
    required this.doctorName,
    required this.speciality,
    required this.profileUrl,
  });
}

class MedicineModel {
  final String name;
  final int xTimes;
  final int xDays; // or week / month

  MedicineModel({
    required this.name,
    required this.xTimes,
    required this.xDays,
  });
}
