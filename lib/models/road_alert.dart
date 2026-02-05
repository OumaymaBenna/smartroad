class RoadAlert {
  final String id;
  final String title;
  final String description;
  final AlertType type;
  final double latitude;
  final double longitude;
  final DateTime date;
  final String? routeName;
  final Severity severity;

  RoadAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.date,
    this.routeName,
    required this.severity,
  });
}

enum AlertType {
  pothole,
  crack,
  landslide,
  flooding,
  roadClosed,
  maintenance,
}

enum Severity {
  low,
  medium,
  high,
  critical,
}
