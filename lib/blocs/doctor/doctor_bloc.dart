import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/models/clinic_model.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/models/education_model.dart';
import 'package:therayu_user/models/experience_model.dart';
import 'package:therayu_user/models/licensing_model.dart';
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
      await Future.delayed(Duration(seconds: 2));
      emit(
        DoctorLoaded(
          DoctorModel(
            id: '1',
            firstName: "John",
            middleName: "Hen",
            lastName: "Doe",
            aboutMe: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis.",
            noOfPatients: 300,
            experienceInYear: 6,
            rating: 4.5,
            reviews: [
              ReviewModel(
                id: '1',
                userId: '2',
                userName: "John Doe",
                rating: 4.5,
                comment:
                "I had severe lower back pain for months. After a few sessions, I felt major relief. Dr. Joshi explains exercises clearly and makes sure you do them correctly",
                createdAt: DateTime(2026, 1, 12, 10, 15),
              ),
              ReviewModel(
                id: '2',
                userId: '4',
                userName: "Rohan P",
                rating: 4.0,
                comment:
                "Good experience overall. My knee pain reduced a lot in 3 weeks. The only issue is waiting time at the clinic during weekends.",
                createdAt: DateTime(2025, 1, 15, 2, 30),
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
            ],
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
                "Shop 5, 2nd Floor, Lotus Plaza, Opp. Amber Park, Kanchan Nagar Road, Bandra West, Mumbai — 400050",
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
                issuingOrganization:
                "Indian Association of Physiotherapists (IAP)",
                issuedYear: "2021",
              ),
            ],
          ),
        ),
      );
    } catch (e) {
      emit(DoctorError(e.toString()));
    }
  }
}
