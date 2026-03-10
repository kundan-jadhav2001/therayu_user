import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/home_bloc.dart';
import 'package:therayu_user/blocs/home_event.dart';
import 'package:therayu_user/blocs/home_state.dart';
import 'package:therayu_user/home_repository.dart';
import 'package:therayu_user/models/dashboard_model.dart';
import '../repository/home_repository.dart';
import '../model/dashboard_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomeBloc(HomeRepository())..add(FetchDashboard("physiotherapy")),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeLoaded) {
              return _buildContent(context, state.dashboardData);
            }

            if (state is HomeError) {
              return Center(child: Text(state.message));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, DashboardModel data) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Services Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _serviceButton(context, "physiotherapy"),
                _serviceButton(context, "yoga"),
                _serviceButton(context, "lab"),
                _serviceButton(context, "ayurvedic"),
              ],
            ),
          ),

          /// Banner
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                data.bannerImage,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// Doctors List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: data.doctors.length,
            itemBuilder: (context, index) {
              final doctor = data.doctors[index];
              return _doctorCard(doctor);
            },
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _serviceButton(BuildContext context, String service) {
    return GestureDetector(
      onTap: () {
        context.read<HomeBloc>().add(ServiceSelected(service));
      },
      child: Chip(label: Text(service)),
    );
  }

  Widget _doctorCard(DoctorModel doctor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.asset(
                doctor.image,
                height: 120,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      doctor.speciality,
                      style: const TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text("Time: ${doctor.time}"),
                    const SizedBox(height: 4),
                    Text("Fee: ${doctor.fee}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
