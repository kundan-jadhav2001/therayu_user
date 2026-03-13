// lib/home/bloc/home_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../home_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc(this.repository) : super(HomeInitial()) {
    /// When HomePage loads
    on<FetchDashboard>((event, emit) async {
      emit(HomeLoading());

      try {
        final data = await repository.fetchDashboard(event.serviceType);
        emit(HomeLoaded(data));
      } catch (e) {
        emit(HomeError("Failed to load dashboard"));
      }
    });

    /// When user selects a service
    on<ServiceSelected>((event, emit) async {
      emit(HomeLoading());

      try {
        final data = await repository.fetchDashboard(event.serviceType);
        emit(HomeLoaded(data));
      } catch (e) {
        emit(HomeError("Failed to load service data"));
      }
    });
  }
}
