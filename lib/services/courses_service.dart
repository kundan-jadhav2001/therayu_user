import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/course_schedule_model.dart';
import 'package:therayu_user/models/instructor_model.dart';
import 'package:therayu_user/utils/enums.dart';

class CoursesService {
  Future<List<CourseModel>> fetchTopCourses() async {
    // GET /courses/top?limit=3
    await Future.delayed(const Duration(seconds: 2));
    return [
      CourseModel(
        id: "1",
        title: "Stretching",
        thumbnail: "",
        instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
        level: CourseLevel.beginner,
        type: CourseType.group,
        mode: CourseMode.offline,
        rating: 4.5,
        totalReviews: 3,
        price: 499.00,
        durationInMinutes: 30,
        maxStudents: 100,
        enrolledStudents: 5,
        schedules: [
          CourseSchedule(
            day: WeekDay.mon,
            startTime: "6: 30 AM",
            endTime: "7:30 AM",
          ),
        ],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Advanced Orthopedic Rehabilitation',
        thumbnail: '',
        instructorId: InstructorObject(id: '1', instructorName: "Jane Smith"),
        level: CourseLevel.advanced,
        type: CourseType.personal,
        mode: CourseMode.offline,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Lower Back Pain Relief Program',
        thumbnail: '',
        instructorId: InstructorObject(id: '5', instructorName: "Heena Doe"),
        level: CourseLevel.intermediate,
        type: CourseType.group,
        mode: CourseMode.online,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
    ];
  }

  Future<List<CourseModel>> fetchRecommendedCourses() async {
    // GET /courses/recommended?limit=5
    await Future.delayed(const Duration(seconds: 6));
    return [
      CourseModel(
        id: "1",
        title: "Stretching",
        thumbnail: "",
        instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
        level: CourseLevel.beginner,
        type: CourseType.group,
        mode: CourseMode.offline,
        rating: 4.5,
        totalReviews: 3,
        price: 499.00,
        durationInMinutes: 30,
        maxStudents: 100,
        enrolledStudents: 5,
        schedules: [
          CourseSchedule(
            day: WeekDay.mon,
            startTime: "6: 30 AM",
            endTime: "7:30 AM",
          ),
        ],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Advanced Orthopedic Rehabilitation',
        thumbnail: '',
        instructorId: InstructorObject(id: '1', instructorName: "Jane Smith"),
        level: CourseLevel.advanced,
        type: CourseType.personal,
        mode: CourseMode.offline,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Lower Back Pain Relief Program',
        thumbnail: '',
        instructorId: InstructorObject(id: '5', instructorName: "Heena Doe"),
        level: CourseLevel.intermediate,
        type: CourseType.group,
        mode: CourseMode.online,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
    ];
  }

  Future<List<CourseModel>> fetchActiveCourses() async {
    await Future.delayed(const Duration(seconds: 2));
    return [
      CourseModel(
        id: "1",
        title: "Stretching",
        thumbnail: "",
        instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
        level: CourseLevel.beginner,
        type: CourseType.group,
        mode: CourseMode.offline,
        rating: 4.5,
        totalReviews: 3,
        price: 499.00,
        durationInMinutes: 30,
        maxStudents: 100,
        enrolledStudents: 5,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Advanced Orthopedic Rehabilitation',
        thumbnail: '',
        instructorId: InstructorObject(id: '1', instructorName: "Jane Smith"),
        level: CourseLevel.advanced,
        type: CourseType.personal,
        mode: CourseMode.offline,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Lower Back Pain Relief Program',
        thumbnail: '',
        instructorId: InstructorObject(id: '5', instructorName: "Heena Doe"),
        level: CourseLevel.intermediate,
        type: CourseType.group,
        mode: CourseMode.online,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
    ];
  }

  Future<List<CourseModel>> fetchPastCourses() async {
    await Future.delayed(const Duration(seconds: 4));
    return [
      CourseModel(
        id: "1",
        title: "Stretching",
        thumbnail: "",
        instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
        level: CourseLevel.beginner,
        type: CourseType.group,
        mode: CourseMode.offline,
        rating: 4.5,
        totalReviews: 3,
        price: 499.00,
        durationInMinutes: 30,
        maxStudents: 100,
        enrolledStudents: 5,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Advanced Orthopedic Rehabilitation',
        thumbnail: '',
        instructorId: InstructorObject(id: '1', instructorName: "Jane Smith"),
        level: CourseLevel.advanced,
        type: CourseType.personal,
        mode: CourseMode.offline,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
      CourseModel(
        id: '4',
        title: 'Lower Back Pain Relief Program',
        thumbnail: '',
        instructorId: InstructorObject(id: '5', instructorName: "Heena Doe"),
        level: CourseLevel.intermediate,
        type: CourseType.group,
        mode: CourseMode.online,
        rating: 4.8,
        totalReviews: 12,
        price: 1999.00,
        durationInMinutes: 60,
        maxStudents: 1,
        enrolledStudents: 0,
        schedules: [],
        isActive: true,
      ),
    ];
  }

}