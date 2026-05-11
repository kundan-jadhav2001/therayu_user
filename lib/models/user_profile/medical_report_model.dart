class MedicalReportModel {
  final String type;
  final String reportedBy;
  final DateTime date;
  final String file;

  MedicalReportModel({
    required this.type,
    required this.reportedBy,
    required this.date,
    required this.file,
  });
}
