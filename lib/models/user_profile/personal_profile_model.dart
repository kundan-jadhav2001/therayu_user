class PersonalProfileModel {
  final int visitsDone;
  final DateTime lastVisit;
  final double healthRating;

  final HealthSummaryModel healthSummary;

  final List<ProfileReportModel> reports;

  PersonalProfileModel({
    required this.visitsDone,
    required this.lastVisit,
    required this.healthRating,
    required this.healthSummary,
    required this.reports,
  });
}

class HealthSummaryModel {
  final String issue;
  final String allergies;
  final String medications;
  final String lifeStyle;
  final int minSleep; // in hrs
  final int maxSleep; // in hrs

  HealthSummaryModel({
    required this.issue,
    required this.allergies,
    required this.medications,
    required this.lifeStyle,
    required this.minSleep,
    required this.maxSleep,
  });
}

class ProfileReportModel {
  final DateTime date;
  final String file;

  ProfileReportModel({required this.date, required this.file});
}
