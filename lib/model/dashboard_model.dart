class DashboardModel {
  final String bannerImage;
  final List<DoctorModel> doctors;

  DashboardModel({required this.bannerImage, required this.doctors});

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      bannerImage: json['bannerImage'] ?? "",
      doctors: (json['doctors'] as List? ?? [])
          .map((e) => DoctorModel.fromJson(e))
          .toList(),
    );
  }
}

class DoctorModel {
  final String name;
  final String specialty;
  final String image;

  DoctorModel({
    required this.name,
    required this.specialty,
    required this.image,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      name: json['name'] ?? "",
      specialty: json['specialty'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
