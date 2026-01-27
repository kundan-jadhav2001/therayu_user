import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/overview/education_model.dart';
import 'package:therayu_user/models/overview/experience_model.dart';
import 'package:therayu_user/models/instructor_model.dart';
import 'package:therayu_user/models/overview/licensing_model.dart';
import 'package:therayu_user/models/overview/class_model.dart';
import 'package:therayu_user/models/review_model.dart';
import 'package:therayu_user/utils/enums.dart';
import 'instructor_event.dart';
import 'instructor_state.dart';

class InstructorBloc extends Bloc<InstructorEvent, InstructorState> {
  InstructorBloc() : super(const InstructorState()) {
    on<LoadInstructor>(_onLoadInstructor);
  }

  Future<void> _onLoadInstructor(
      LoadInstructor event,
      Emitter<InstructorState> emit,
      ) async {
    try {
      emit(InstructorLoading());

      final results = await Future.wait([
        _onLoadInstructorDetails(),
        _onLoadInstructorCourses(),
        _onLoadInstructorReviews(),
      ]);

      final instructor = results[0] as InstructorModel;
      final courses = results[1] as List<CourseModel>;
      final reviews = results[2] as List<ReviewModel>;

      emit(InstructorLoaded(
        instructor: instructor,
        courses: courses,
        reviews: reviews,
      ));

    } catch(e) {
      emit(InstructorError(e.toString()));
    }
  }

  Future<InstructorModel> _onLoadInstructorDetails() async {

      await Future.delayed(Duration(seconds: 4));
      final mockInstructor = InstructorModel(
        id: '1',
        firstName: "Heena",
        middleName: "Jay",
        lastName: "Doe",
        profileImage: "",
        bio:
            "Hi! I am Heena Doe, an E-RYT 500 certified yoga instructor and a certified Yoga Therapist (IAYT certified if applicable), specializes in safely guiding individuals through movement practices to address and manage orthopedic conditions and chronic pain. With a deep understanding of anatomy, biomechanics, and pathology, [Instructor Name]'s approach is rooted in the principles of safe, alignment-focused movement to support healing and mobility.",
        experienceYears: 2,
        rating: 4.5,
        totalStudents: 20,
        specializations: ["Physio"],
        certificates: [""],
        experiences: [
          ExperienceModel(
            position: "Senior Orthopedic Physiotherapist",
            start: "2018",
            end: "2023",
            companyName: "Apollo Hospitals, Mumbai",
          ),
        ],
        isVerified: true,
        classes: [
          ClassModel(
            name: "Therayu Yoga Center",
            address:
                "Shopt 5, 2nd Floor, Lotus Plaza, Opp. Amber Park, Kanchan Nagar Road, Bandra West, Mumbai - 400050",
          ),
        ],
        educations: [
          EducationModel(
            universityName: "XYZ University",
            start: "2021",
            end: "2023",
            specialization: "Master’s Degree (Specialization)",
          ),
          EducationModel(
            universityName: "XYZ University",
            start: "2017",
            end: "2020",
            specialization: "Bachelor’s Degree (Specialization)",
          ),
        ],
        licenses: [
          LicensingModel(
            title: "Registration Yoga Master",
            issuingOrganization: "Indian Association of Physiotherapists (IAP)",
            issuedYear: "2021",
          ),
        ],
      );
      return mockInstructor;
  }

  Future<List<CourseModel>> _onLoadInstructorCourses() async {

      await Future.delayed(Duration(seconds: 2));
      final mockInstructorCourses = [
        CourseModel(
          id: '1',
          title: 'Stretching',
          thumbnail: '',
          instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
          level: CourseLevel.beginner,
          type: CourseType.group,
          mode: CourseMode.online,
          rating: 4.7,
          totalReviews: 3,
          price: 299.00,
          durationInMinutes: 30,
          maxStudents: 100,
          enrolledStudents: 5,
          schedules: [],
          isActive: true,
        ),

        CourseModel(
          id: '2',
          title: 'Posture Correction Therapy',
          thumbnail: '',
          instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
          level: CourseLevel.intermediate,
          type: CourseType.personal,
          mode: CourseMode.online,
          rating: 4.9,
          totalReviews: 18,
          price: 999.00,
          durationInMinutes: 45,
          maxStudents: 1,
          enrolledStudents: 1,
          schedules: [],
          isActive: true,
        ),

        CourseModel(
          id: '3',
          title: 'Lower Back Pain Relief Program',
          thumbnail: '',
          instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
          level: CourseLevel.beginner,
          type: CourseType.group,
          mode: CourseMode.offline,
          rating: 4.6,
          totalReviews: 42,
          price: 499.00,
          durationInMinutes: 60,
          maxStudents: 25,
          enrolledStudents: 17,
          schedules: [],
          isActive: true,
        ),

        CourseModel(
          id: '4',
          title: 'Advanced Orthopedic Rehabilitation',
          thumbnail: '',
          instructorId: InstructorObject(id: '1', instructorName: "John Doe"),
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
      ];
      return mockInstructorCourses;

  }

  Future<List<ReviewModel>> _onLoadInstructorReviews() async {
      await Future.delayed(Duration(seconds: 2));
      final mockInstructorReviews = [
        ReviewModel(
          id: '1',
          userId: '3',
          userName: 'Roxx Roxx',
          rating: 4.5,
          comment:
          'Amazing instructor! The yoga sessions have really helped me improve my flexibility and mental wellbeing.',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),

        ReviewModel(
          id: '2',
          userId: '4',
          userName: 'Anjali Mehta',
          rating: 5.0,
          comment:
          'Very professional and knowledgeable. She explains each exercise clearly and corrects posture patiently.',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
        ),

        ReviewModel(
          id: '3',
          userId: '5',
          userName: 'Rahul Verma',
          rating: 4.0,
          comment:
          'Good sessions overall. Helped me a lot with my back pain. Would recommend to anyone with a desk job.',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
        ),

        ReviewModel(
          id: '4',
          userId: '6',
          userName: 'Sneha Kulkarni',
          rating: 4.8,
          comment:
          'I joined for posture correction and the improvement is clearly visible within a month. Highly recommended!',
          createdAt: DateTime.now().subtract(const Duration(days: 14)),
        ),

        ReviewModel(
          id: '5',
          userId: '7',
          userName: 'Amit Patel',
          rating: 3.5,
          comment:
          'Sessions are good but timing flexibility could be better. Otherwise content is very helpful.',
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
        ),
      ];
      return mockInstructorReviews;
  }

}
