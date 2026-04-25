class PersonalProfileModel {
  final int? visitsDone;
  final DateTime? lastVisit;
  final double? healthRating;

  final HealthSummaryModel? healthSummary;

  final List<ProfileReportModel>? reports;

  PersonalProfileModel({
    this.visitsDone,
    this.lastVisit,
    this.healthRating,
    this.healthSummary,
    this.reports,
  });
}

class HealthSummaryModel {
  final String? issue;
  final String? allergies;
  final String? medications;
  final String? lifeStyle;
  final int? minSleep; // in hrs
  final int? maxSleep; // in hrs

  HealthSummaryModel({
    this.issue,
    this.allergies,
    this.medications,
    this.lifeStyle,
    this.minSleep,
    this.maxSleep,
  });
}

class ProfileReportModel {
  final DateTime? date;
  final String? file;

  ProfileReportModel({this.date, this.file});
}
