import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/services/user_service.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  final UserService userService = UserService();
  DoctorBloc() : super(DoctorInitial()) {
    on<LoadDoctorDetails>(_onLoadDoctorDetails);
  }

  Future<void> _onLoadDoctorDetails(LoadDoctorDetails event, Emitter<DoctorState> emit) async {
    emit(DoctorLoading());
    try {
      final doctorProfileResponse = await userService.getDoctorDetails(event.doctorId);
      emit(DoctorLoaded(doctorDetails: doctorProfileResponse));
    } catch(e) {
      emit(DoctorError(e.toString()));
    }
  }
}
