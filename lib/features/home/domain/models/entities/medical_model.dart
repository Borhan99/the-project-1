import 'dart:convert';

List<MedicalModel> medicalModelFromMap(String str) => List<MedicalModel>.from(
  json.decode(str).map((x) => MedicalModel.fromMap(x)),
);

String medicalModelToMap(List<MedicalModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class MedicalModel {
  final int id;
  final String name;
  final String? image;
  final String? location;
  final int rating;
  final int reviewsCount;
  final String distance;

  MedicalModel({
    required this.id,
    required this.name,
    required this.image,
    required this.location,
    required this.rating,
    required this.reviewsCount,
    required this.distance,
  });

  factory MedicalModel.fromMap(Map<String, dynamic> json) => MedicalModel(
    id: json["id"],
    name: json["name"],
    image: json["image"],
    location: json["location"]!,
    rating: json["rating"],
    reviewsCount: json["reviews_count"],
    distance: json["distance"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "image": image,
    "location": location,
    "rating": rating,
    "reviews_count": reviewsCount,
    "distance": distance,
  };
}

// enum Location {
//   CENTRAL_SQUARE_BOSTON_MA,
//   EAST_SIDE_PARK_MIAMI_FL,
//   NORTH_DISTRICT_SEATTLE_WA,
// }

// final locationValues = EnumValues({
//   "Central Square, Boston, MA": Location.CENTRAL_SQUARE_BOSTON_MA,
//   "East Side Park, Miami, FL": Location.EAST_SIDE_PARK_MIAMI_FL,
//   "North District, Seattle, WA": Location.NORTH_DISTRICT_SEATTLE_WA,
// });

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
