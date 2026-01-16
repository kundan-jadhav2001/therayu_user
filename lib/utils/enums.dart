enum CourseLevel { beginner, intermediate, advanced }
enum CourseType { personal, group }
enum CourseMode { online, offline }
enum WeekDay { mon, tue, wed, thu, fri, sat, sun }
enum ExerciseLevel { beginner, intermediate, advanced }
enum Consultation { online, inPerson }

extension CourseLevelX on CourseLevel {
  String get displayName {
    switch (this) {
      case CourseLevel.beginner:
        return 'Beginner';
      case CourseLevel.intermediate:
        return 'Intermediate';
      case CourseLevel.advanced:
        return 'Advance';
    }
  }
}

extension CourseTypeX on CourseType {
  String get displayName {
    switch (this) {
      case CourseType.personal:
        return 'Personal';
      case CourseType.group:
        return 'Group';
    }
  }
}

extension CourseModeX on CourseMode {
  String get displayName {
    switch (this) {
      case CourseMode.offline:
        return 'Offline';
      case CourseMode.online:
        return 'Online';
    }
  }
}

extension ExerciseLevelX on ExerciseLevel {
  String get displayName {
    switch (this) {
      case ExerciseLevel.beginner:
        return 'Beginner';
      case ExerciseLevel.intermediate:
        return 'Intermediate';
      case ExerciseLevel.advanced:
        return 'Advance';
    }
  }
}

extension ConsultatioinX on Consultation {
  String get displayName {
    switch (this) {
      case Consultation.online:
        return "Online";
      case Consultation.inPerson:
        return "In-Person";
    }
  }
}
