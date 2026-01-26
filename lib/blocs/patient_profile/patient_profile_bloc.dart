import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/models/patient_profile_data.dart';
import 'package:therayu_user/repositories/patient_profile_repository.dart';
import 'package:therayu_user/services/api_service.dart';

class PatientProfileBloc extends Bloc<PatientProfileEvent, PatientProfileState> {
  final PatientProfileRepository _repository;

  PatientProfileBloc({PatientProfileRepository? repository})
      : _repository = repository ?? PatientProfileRepository(),
        super(
          const PatientProfileLoaded(
            stepIndex: 0,
            data: PatientProfileData(),
          ),
        ) {
    // Register event handlers
    on<UpdatePersonalInfo>(_onUpdatePersonalInfo);
    on<UpdateContactInfo>(_onUpdateContactInfo);
    on<UpdateMedicalInfo>(_onUpdateMedicalInfo);
    on<UpdateProfileImage>(_onUpdateProfileImage);
    on<GoToStep>(_onGoToStep);
    on<SubmitProfile>(_onSubmitProfile);
  }

  // Generic method to handle state updates with error handling
  void _safeUpdateState<T extends PatientProfileEvent>(
    T event,
    Emitter<PatientProfileState> emit,
    PatientProfileData Function(PatientProfileData) updateFunction,
    String errorMessage,
  ) {
    final currentState = state;
    if (currentState is! PatientProfileLoaded) return;

    try {
      final updatedData = updateFunction(currentState.data);
      emit(currentState.copyWith(data: updatedData));
    } catch (e) {
      emit(PatientProfileError(message: '$errorMessage: $e'));
      // Restore previous state after showing error
      emit(currentState);
    }
  }

  // Step 1: Personal Information
  void _onUpdatePersonalInfo(
    UpdatePersonalInfo event,
    Emitter<PatientProfileState> emit,
  ) {
    _safeUpdateState(
      event,
      emit,
      (data) => data.copyWith(
        firstName: event.personalData.firstName,
        middleName: event.personalData.middleName,
        lastName: event.personalData.lastName,
        age: event.personalData.age,
        gender: event.personalData.gender,
      ),
      'Failed to update personal information',
    );
  }

  // Step 2: Contact Information
  void _onUpdateContactInfo(
    UpdateContactInfo event,
    Emitter<PatientProfileState> emit,
  ) {
    _safeUpdateState(
      event,
      emit,
      (data) => data.copyWith(
        phoneNumber: event.contactData.phoneNumber,
        emailId: event.contactData.emailId,
        address: event.contactData.address,
        emergencyContactName: event.contactData.emergencyContactName,
        emergencyContactNumber: event.contactData.emergencyContactNumber,
      ),
      'Failed to update contact information',
    );
  }

  // Step 3: Medical Background
  void _onUpdateMedicalInfo(
    UpdateMedicalInfo event,
    Emitter<PatientProfileState> emit,
  ) {
    _safeUpdateState(
      event,
      emit,
      (data) {
        final updatedData = data.copyWith(
          bloodGroup: event.medicalData.bloodGroup,
          heightCm: event.medicalData.heightCm,
          weightKg: event.medicalData.weightKg,
          currentMedication: event.medicalData.currentMedication,
          pastSurgeries: event.medicalData.pastSurgeries,
        );

        // Calculate and set BMI
        final calculatedBMI = updatedData.calculateBMI();
        return updatedData.copyWith(bmi: calculatedBMI);
      },
      'Failed to update medical information',
    );
  }

  // Update Profile Image
  void _onUpdateProfileImage(
    UpdateProfileImage event,
    Emitter<PatientProfileState> emit,
  ) {
    _safeUpdateState(
      event,
      emit,
      (data) => data.copyWith(profileImagePath: event.imagePath),
      'Failed to update profile image',
    );
  }

  // Navigation
  void _onGoToStep(
    GoToStep event,
    Emitter<PatientProfileState> emit,
  ) {
    final currentState = state;
    if (currentState is! PatientProfileLoaded) return;

    try {
      if (event.stepIndex < 0 || event.stepIndex > 2) {
        emit(PatientProfileError(
          message: 'Invalid step index: ${event.stepIndex}',
        ));
        emit(currentState);
        return;
      }

      emit(currentState.copyWith(stepIndex: event.stepIndex));
    } catch (e) {
      emit(PatientProfileError(message: 'Failed to navigate to step: $e'));
      emit(currentState);
    }
  }

  // submit profile
  
  Future<void> _onSubmitProfile(
    SubmitProfile event,
    Emitter<PatientProfileState> emit,
  ) async {
    final currentState = state;
    if (currentState is! PatientProfileLoaded) return;

    try {
      // Show loading state
      emit(PatientProfileLoading());

      // Calculate final BMI if not already set
      final data = currentState.data;
      final finalBmi = data.bmi ?? data.calculateBMI();
      final completeData = data.copyWith(bmi: finalBmi);

      // Submit to backend API
      final userId = await _repository.submitProfile(completeData);

      // Show success state with user ID
      emit(PatientProfileSubmitted(data: completeData));
      
      // Log success (optional)
      print('---Profile submitted successfully! User ID: $userId');
      
    } on ApiException catch (e) {
      // Handle API-specific errors
      emit(PatientProfileError(
        message: e.message,
      ));
      
      // Restore previous state
      emit(currentState);
      
    } catch (e) {
      // Handle unexpected errors
      emit(PatientProfileError(
        message: 'Failed to submit profile. Please try again.',
      ));
      
      // Restore previous state
      emit(currentState);
      
      // Log error for debugging
      print('---Profile submission error: $e');
    }
  }
}