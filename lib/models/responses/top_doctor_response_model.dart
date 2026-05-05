class TopDoctorResponseModel {
  final List<TopDoctorModel> content;
  final PageAbleModel pageable;
  final int totalPages;
  final int totalElements;
  final bool last;
  final int numberOfElements;
  final int size;
  final int number;
  final SortModel sort;
  final bool first;
  final bool empty;

  TopDoctorResponseModel({
    required this.content,
    required this.pageable,
    required this.totalPages,
    required this.totalElements,
    required this.last,
    required this.numberOfElements,
    required this.size,
    required this.number,
    required this.sort,
    required this.first,
    required this.empty,
  });

  factory TopDoctorResponseModel.fromJson(Map<String, dynamic> json) {
    return TopDoctorResponseModel(
      content: (json['content'] as List)
          .map((e) => TopDoctorModel.fromJson(e))
          .toList(),
      pageable: PageAbleModel.fromJson(json['pageable']),
      totalPages: json['totalPages'],
      totalElements: json['totalElements'],
      last: json['last'],
      numberOfElements: json['numberOfElements'],
      size: json['size'],
      number: json['number'],
      sort: SortModel.formJson(json['sort']),
      first: json['first'],
      empty: json['empty'],
    );
  }
}

class TopDoctorModel {
  final int doctorId;
  final String doctorName;
  final String specialty;
  final int rating;
  final int experience;
  final double fee;
  final String city;
  final String profilePic;

  TopDoctorModel({
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.rating,
    required this.experience,
    required this.fee,
    required this.city,
    required this.profilePic,
  });

  factory TopDoctorModel.fromJson(Map<String, dynamic> json) {
    return TopDoctorModel(
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      specialty: json['specialty'],
      rating: json['rating'],
      experience: json['experience'],
      fee: json['fee'],
      city: json['city'],
      profilePic: json['profilePic'],
    );
  }
}

class PageAbleModel {
  final int pageNumber;
  final int pageSize;
  final SortModel sort;
  final int offset;
  final bool paged;
  final bool unpaged;

  PageAbleModel({
    required this.pageNumber,
    required this.pageSize,
    required this.sort,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });

  factory PageAbleModel.fromJson(Map<String, dynamic> json) {
    return PageAbleModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      sort: SortModel.formJson(json['sort']),
      offset: json['offset'],
      paged: json['paged'],
      unpaged: json['unpaged'],
    );
  }
}

class SortModel {
  final bool unsorted;
  final bool sorted;
  final bool empty;

  SortModel({
    required this.unsorted,
    required this.sorted,
    required this.empty,
  });

  factory SortModel.formJson(Map<String, dynamic> json) {
    return SortModel(
      unsorted: json['unsorted'],
      sorted: json['sorted'],
      empty: json['empty'],
    );
  }
}
