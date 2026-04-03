class CityName {
  final String? city;
  const CityName({this.city});

  Map<String, dynamic> toJson() {
    final map = {"city": city};
    return map;
  }
}
