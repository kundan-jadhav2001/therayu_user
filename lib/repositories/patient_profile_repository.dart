import 'package:therayu_user/models/patient_profile_data.dart';
import 'package:therayu_user/services/api_service.dart';

class PatientProfileRepository {
  final ApiService _apiService;

  PatientProfileRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  /// Submit patient profile (creates new profile)
  Future<int> submitProfile(PatientProfileData profileData) async {
    final response = await _apiService.createPatientProfile(profileData);
    
    // Extract user ID from response
    final userId = response['id'] as int?;
    if (userId == null) {
      throw Exception('Failed to get user ID from response');
    }
    
    return userId;
  }

  /// Update existing patient profile
  Future<void> updateProfile(int userId, PatientProfileData profileData) async {
    await _apiService.updatePatientProfile(userId, profileData);
  }

  /// Get patient profile by ID
  Future<PatientProfileData> getProfile(int userId) async {
    final response = await _apiService.getUserProfile(userId);
    return PatientProfileData.fromJson(response);
  }
}