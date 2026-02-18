class TreatmentPlanModel {
  final String consultingDoctor;
  final String physiotherapist;
  final String mode;
  final Duration duration; // in day or weeks
  final int frequency; // sessions/week

  final List<TreatmentSessionModel> treatmentSessions;
  final List<ExerciseModel> exerciseAllotted;

  final DateTime reviewDate;
  final String tip;

  TreatmentPlanModel({
    required this.consultingDoctor,
    required this.physiotherapist,
    required this.mode,
    required this.duration,
    required this.frequency,

    required this.treatmentSessions,
    required this.exerciseAllotted,

    required this.reviewDate,
    required this.tip,
  });
}

class TreatmentSessionModel {
  final String focusArea;
  final String keyExercise;
  final int duration; // mins/day
  final double progress;
  final bool isExpanded;

  TreatmentSessionModel({
    required this.focusArea,
    required this.keyExercise,
    required this.duration,
    required this.progress,
    this.isExpanded = false,
  });

  TreatmentSessionModel copyWith({required bool? isExpanded}) {
    return TreatmentSessionModel(
      focusArea: focusArea,
      keyExercise: keyExercise,
      duration: duration,
      progress: progress,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}

class ExerciseModel {
  final String exercise;
  final String duration; // in min
  final String reps;

  ExerciseModel({
    required this.exercise,
    required this.duration,
    required this.reps,
  });
}
