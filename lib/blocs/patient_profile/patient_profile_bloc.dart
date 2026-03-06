import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_event.dart';
import 'package:therayu_user/blocs/patient_profile/patient_profile_state.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_state.dart';
import 'package:therayu_user/models/create_user_profile.dart';
import 'package:therayu_user/services/api_service.dart';

class PatientProfileBloc
    extends Bloc<PatientProfileEvent, PatientProfileState> {
  final ApiService _apiService = ApiService();

  PatientProfileBloc()
    : super(const PatientProfileLoaded(stepIndex: 0, data: UserProfileData())) {
    // Register event handlers
    on<UpdatePersonalInfo>(_onUpdatePersonalInfo);
    on<UpdateContactInfo>(_onUpdateContactInfo);
    on<UpdateMedicalInfo>(_onUpdateMedicalInfo);
    on<GoToStep>(_onGoToStep);
    on<SubmitProfile>(_onSubmitProfile);
  }

  // Generic method to handle state updates with error handling
  void _safeUpdateState<T extends PatientProfileEvent>(
    T event,
    Emitter<PatientProfileState> emit,
    UserProfileData Function(UserProfileData) updateFunction,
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
        dob: event.personalData.dob,
        gender: event.personalData.gender,
        occupation: event.personalData.occupation,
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
        addressLine1: event.contactData.addressLine1,
        addressLine2: event.contactData.addressLine2,
        cityId: event.contactData.cityId,
      ),
      'Failed to update contact information',
    );
  }

  // Step 3: Medical Background
  void _onUpdateMedicalInfo(
    UpdateMedicalInfo event,
    Emitter<PatientProfileState> emit,
  ) {
    // _safeUpdateState(event, emit, (data) {
    //   final updatedData = data.copyWith(
    //     bloodGroup: event.medicalData.bloodGroup,
    //     heightCm: event.medicalData.heightCm,
    //     weightKg: event.medicalData.weightKg,
    //     currentMedication: event.medicalData.currentMedication,
    //     pastSurgeries: event.medicalData.pastSurgeries,
    //   );

    //   // Calculate and set BMI
    //   final calculatedBMI = updatedData.calculateBMI();
    //   return updatedData.copyWith(bmi: calculatedBMI);
    // }, 'Failed to update medical information');
  }

  // Navigation
  void _onGoToStep(GoToStep event, Emitter<PatientProfileState> emit) {
    final currentState = state;
    if (currentState is! PatientProfileLoaded) return;

    try {
      if (event.stepIndex < 0 || event.stepIndex > 2) {
        emit(
          PatientProfileError(
            message: 'Invalid step index: ${event.stepIndex}',
          ),
        );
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

      final data = currentState.data;

      // Submit to backend API
      final response = await _apiService.createPatientProfile(data);

      if (response.statusCode == 201) {
        debugPrint("got response as 201");
        if (event.context.mounted) {
          debugPrint("redirecting to home from create patient profile");
          Navigator.pushNamedAndRemoveUntil(
            event.context,
            '/',
            (Route<dynamic> route) => false,
          );
        }
      } else {
        emit(PatientProfileError(message: response.body));
      }
    } on ApiException catch (e) {
      // Handle API-specific errors
      emit(PatientProfileError(message: e.message));

      // Restore previous state
      emit(currentState);
    } catch (e) {
      // Handle unexpected errors
      emit(
        PatientProfileError(
          message: 'Failed to submit profile. Please try again.',
        ),
      );

      // Restore previous state
      emit(currentState);

      // Log error for debugging
      debugPrint('---Profile submission error: $e');
    }
  }
}
