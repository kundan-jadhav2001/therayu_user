// lib/home/bloc/home_event.dart

abstract class HomeEvent {}

/// Triggered when HomePage loads
class FetchDashboard extends HomeEvent {
  final String serviceType;

  FetchDashboard(this.serviceType);
}

/// Triggered when user selects a different service
class ServiceSelected extends HomeEvent {
  final String serviceType;

  ServiceSelected(this.serviceType);
}
