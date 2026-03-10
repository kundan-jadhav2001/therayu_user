// lib/home/bloc/home_state.dart

import 'package:therayu_user/model/dashboard_model.dart';

import '../models/dashboard_model.dart';
import '../model/dashboard_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final DashboardModel dashboardData;

  HomeLoaded(this.dashboardData);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
