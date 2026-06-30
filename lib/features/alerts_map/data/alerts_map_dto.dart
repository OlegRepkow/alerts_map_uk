class AlertsMapDto {
  const AlertsMapDto({
    required this.locationOblast,
    required this.startedAt,
    required this.locationUid,
  });

  factory AlertsMapDto.fromJson(Map<String, dynamic> json) {
    return AlertsMapDto(
      locationOblast: json['location_oblast'] as String? ?? '',
      startedAt: json['started_at'] as String? ?? '',
      locationUid:
          int.tryParse(
            json['location_uid']?.toString() ?? '',
          ) ??
          0,
    );
  }

  final String locationOblast;
  final String startedAt;
  final int locationUid;
}
