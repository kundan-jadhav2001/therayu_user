import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/models/overview/clinic_model.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/models/overview/education_model.dart';
import 'package:therayu_user/models/overview/experience_model.dart';
import 'package:therayu_user/models/overview/licensing_model.dart';
import 'package:therayu_user/models/review_model.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  DoctorBloc() : super(DoctorInitial()) {
    on<LoadDoctor>(_onLoadDoctor);
  }

  Future<void> _onLoadDoctor(
    LoadDoctor event,
    Emitter<DoctorState> emit,
  ) async {
    try {
      emit(DoctorLoading());

      final results = await Future.wait([
        _onLoadDoctorDetails(),
        _onLoadDoctorReviews(),
      ]);

      final doctor = results[0] as DoctorModel;
      final reviews = results[1] as List<ReviewModel>;

      emit(DoctorLoaded(doctor: doctor, reviews: reviews));

    } catch (e) {
      emit(DoctorError(e.toString()));
    }
  }

  Future<DoctorModel> _onLoadDoctorDetails() async {
    await Future.delayed(Duration(seconds: 4));
    final mockDoctor = DoctorModel(
      id: '1',
      firstName: "John",
      middleName: "Hen",
      lastName: "Doe",
      aboutMe:
          "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis.",
      noOfPatients: 300,
      experienceInYear: 6,
      rating: 4.5,
      experiences: [
        ExperienceModel(
          position: "Senior Orthopedic Physiotherapist",
          start: "2018",
          end: "2023",
          companyName: "Apollo Hospitals, Mumbai",
        ),
        ExperienceModel(
          position: "Senior Orthopedic Physiotherapist",
          start: "2018",
          end: "2023",
          companyName: "Apollo Hospitals, Mumbai",
        ),
      ],
      clinics: [
        ClinicModel(
          name: "Therayu Physiotherapy & Rehab Center",
          address:
              "Shop 5, 2nd Floor, Lotus Plaza,Opp. Amber Park, Kanchan Nagar Road,Bandra West, Mumbai — 400050",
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
          title: "Registered Physiotherapist",
          issuingOrganization: "Indian Association of Physiotherapists (IAP)",
          issuedYear: "2021",
        ),
      ],
    );
    return mockDoctor;
  }

  Future<List<ReviewModel>> _onLoadDoctorReviews() async {
    await Future.delayed(Duration(seconds: 2));
    final mockDoctorReviews = [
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
    return mockDoctorReviews;
  }
}
