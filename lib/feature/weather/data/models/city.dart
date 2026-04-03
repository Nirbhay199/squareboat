import 'package:moodtravel/feature/weather/domain/entities/city_entity.dart';

class City {
  const City({
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.country,
    required this.state,
  });

  final String? name;
  final double? latitude;
  final double? longitude;
  final String? country;
  final String? state;

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: json["name"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      country: json["country"],
      state: json["state"],
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "latitude": latitude,
        "longitude": longitude,
        "country": country,
        "state": state,
      };
}
