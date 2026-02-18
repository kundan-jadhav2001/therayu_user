class ProgressModel {
  final int exerciseAllotted;
  final int exerciseDone;

  final int pastPain;
  final int presentPain;
  final double pastMobility;
  final double presentMobility;
  final int pastForwardBend; // in degree
  final int presentForwardBend;
  final int pastBackwardBend;
  final int presentBackwardBend;

  final String progress;
  final String functionActivity;
  final String focus;
  final String improvement;

  ProgressModel({
    required this.exerciseAllotted,
    required this.exerciseDone,
    required this.pastPain,
    required this.presentPain,
    required this.pastMobility,
    required this.presentMobility,
    required this.pastForwardBend,
    required this.presentForwardBend,
    required this.pastBackwardBend,
    required this.presentBackwardBend,
    required this.progress,
    required this.functionActivity,
    required this.focus,
    required this.improvement,
  });
}
