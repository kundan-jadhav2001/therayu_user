

import 'package:therayu_user/models/instructor_model.dart';

class InstructorService {
  Future<List<InstructorModel>> fetchTopInstructors() async {
    // GET /instructors/top?limit=10
    await Future.delayed(const Duration(seconds: 4));
    final List<InstructorModel> mockInstructors = [
      InstructorModel(
        id: 'inst_001',
        firstName: 'Heena',
        middleName: '',
        lastName: 'Sharma',
        profileImage: 'assets/images/instructors/heena.png',
        bio:
        'Certified yoga instructor with a focus on therapeutic yoga and mindfulness.',
        experienceYears: 5,
        rating: 4.6,
        totalStudents: 320,
        specializations: ['Yoga', 'Therapeutic Yoga'],
        certificates: [
          'RYT 200',
          'Yoga Alliance Certified',
        ],
        experiences:[],
        isVerified: true, classes: [], educations: [], licenses: [],
      ),

      InstructorModel(
        id: 'inst_002',
        firstName: 'Amit',
        middleName: '',
        lastName: 'Verma',
        profileImage: 'assets/images/instructors/amit.png',
        bio:
        'Physio expert specializing in injury recovery and mobility training.',
        experienceYears: 8,
        rating: 4.8,
        totalStudents: 540,
        specializations: ['Physiotherapy', 'Rehabilitation'],
        certificates: [
          'BPT',
          'MPT (Orthopedics)',
        ],
        experiences: [],
        isVerified: true, classes: [], educations: [], licenses: [],
      ),

      InstructorModel(
        id: 'inst_003',
        firstName: 'Riya',
        middleName: '',
        lastName: 'Mehta',
        profileImage: 'assets/images/instructors/riya.png',
        bio:
        'Beginner-friendly yoga coach focusing on flexibility and posture correction.',
        experienceYears: 3,
        rating: 4.4,
        totalStudents: 180,
        specializations: ['Yoga', 'Posture Correction'],
        certificates: [
          'RYT 200',
        ],
        experiences: [],
        isVerified: false, classes: [], educations: [], licenses: [],
      ),

      InstructorModel(
        id: 'inst_004',
        firstName: 'Suresh',
        middleName: '',
        lastName: 'Patil',
        profileImage: 'assets/images/instructors/suresh.png',
        bio:
        'Advanced rehabilitation specialist for chronic pain and post-surgery recovery.',
        experienceYears: 12,
        rating: 4.9,
        totalStudents: 890,
        specializations: ['Rehab', 'Physiotherapy'],
        certificates: [
          'MPT',
          'Sports Injury Specialist',
        ],
        experiences: [],
        isVerified: true, classes: [], educations: [], licenses: [],
      ),
    ];

    return mockInstructors;
  }
}