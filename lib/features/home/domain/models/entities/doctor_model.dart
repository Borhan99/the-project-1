import 'dart:convert';

List<DoctorModel> doctorModelFromMap(String str) =>
    List<DoctorModel>.from(json.decode(str).map((x) => DoctorModel.fromMap(x)));

String doctorModelToMap(List<DoctorModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class DoctorModel {
  final int id;
  final String name;
  final String specialization;
  final String image;
  final String location;
  final int patientsCount;
  final int experienceRate;
  final int rating;
  final String about;
  final WorkingTime workingTime;
  final List<Review> reviews;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.image,
    required this.location,
    required this.patientsCount,
    required this.experienceRate,
    required this.rating,
    required this.about,
    required this.workingTime,
    required this.reviews,
  });

  factory DoctorModel.fromMap(Map<String, dynamic> json) => DoctorModel(
    id: json["id"],
    name: json["name"],
    specialization: json["specialization"],
    image: json["image"],
    location: json["location"]!,
    patientsCount: json["patients_count"],
    experienceRate: json["experience_rate"],
    rating: json["rating"],
    about: json["about"],
    workingTime: workingTimeValues.map[json["working_time"]]!,
    reviews: List<Review>.from(json["reviews"].map((x) => Review.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "specialization": specialization,
    "image": image,
    "location": locationValues.reverse[location],
    "patients_count": patientsCount,
    "experience_rate": experienceRate,
    "rating": rating,
    "about": about,
    "working_time": workingTimeValues.reverse[workingTime],
    "reviews": List<dynamic>.from(reviews.map((x) => x.toMap())),
  };
}

enum Location {
  HEALTH_TOWERS_CHICAGO_IL,
  MEDICAL_PLAZA_NEW_YORK_NY,
  UNITY_CLINIC_HOUSTON_TX,
  WELLNESS_CENTER_LOS_ANGELES_CA,
}

final locationValues = EnumValues({
  "Health Towers, Chicago, IL": Location.HEALTH_TOWERS_CHICAGO_IL,
  "Medical Plaza, New York, NY": Location.MEDICAL_PLAZA_NEW_YORK_NY,
  "Unity Clinic, Houston, TX": Location.UNITY_CLINIC_HOUSTON_TX,
  "Wellness Center, Los Angeles, CA": Location.WELLNESS_CENTER_LOS_ANGELES_CA,
});

class Review {
  final int id;
  final String username;
  final int rating;
  final String reviewBody;

  Review({
    required this.id,
    required this.username,
    required this.rating,
    required this.reviewBody,
  });

  factory Review.fromMap(Map<String, dynamic> json) => Review(
    id: json["id"],
    username: json["username"],
    rating: json["rating"],
    reviewBody: json["review_body"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "username": username,
    "rating": rating,
    "review_body": reviewBody,
  };
}

enum WorkingTime { MONDAY_FRIDAY_0800_AM_1800_PM }

final workingTimeValues = EnumValues({
  "Monday-Friday, 08.00 AM-18.00 PM": WorkingTime.MONDAY_FRIDAY_0800_AM_1800_PM,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
