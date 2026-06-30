enum AlertStatus {
  active,
  partial,
  unactive,
  none;

  factory AlertStatus.fromApi(String value) {
    switch (value.trim()) {
      case '"A"':
        return AlertStatus.active;
      case '"P"':
        return AlertStatus.partial;
      case '"N"':
        return AlertStatus.unactive;
      default:
        return AlertStatus.none;
    }
  }
}
