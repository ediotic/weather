class Wind {
  final double speed;
  final double gust;
  final int deg;

  Wind({required this.speed, required this.gust, required this.deg});

  factory Wind.fromJson(Map<String, dynamic> json) {
    return Wind(
      speed: (json['speed']).toDouble(),
      gust: (json['gust'])?.toDouble() ?? 0.0,
      deg: json['deg'] ?? 0,
    );
  }
}
