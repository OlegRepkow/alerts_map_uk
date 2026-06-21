import 'package:alerts_map_uk/features/region_alerts/domain/alert_status.dart';
import 'package:flutter/material.dart';

extension AlertStatusExt on AlertStatus? {
  Color get appBarColor {
    switch (this) {
      case AlertStatus.active:
      case AlertStatus.partial:
        return const Color.fromRGBO(255, 46, 26, 1);
      case AlertStatus.unactive:
        return const Color.fromRGBO(122, 252, 104, 1);
      case AlertStatus.none:
      case null:
        return const Color.fromRGBO(170, 219, 247, 1);
    }
  }

  Gradient get backgroundColor {
    switch (this) {
      case AlertStatus.active:
      case AlertStatus.partial:
        return LinearGradient(
          begin: Alignment.topCenter,
          colors: [
            Color.fromRGBO(163, 0, 0, 1),
            Color.fromRGBO(255, 46, 46, 1),
          ],
        );
      case AlertStatus.unactive:
        return LinearGradient(
          begin: Alignment.topCenter,
          colors: [
            Color.fromRGBO(1, 165, 88, 1),
            Color.fromRGBO(122, 252, 104, 1),
          ],
        );
      case AlertStatus.none:
      case null:
        return LinearGradient(
          begin: Alignment.topCenter,
          colors: [
            Color.fromRGBO(125, 200, 242, 1),
            Color.fromRGBO(170, 219, 247, 1),
          ],
        );
    }
  }

  String get iconPath {
    switch (this) {
      case AlertStatus.active:
      case AlertStatus.partial:
        return 'assets/images/alarm.png';
      case AlertStatus.unactive:
        return 'assets/images/done.png';
      case AlertStatus.none:
      case null:
        return 'assets/images/city.png';
    }
  }

  String? get message {
    switch (this) {
      case AlertStatus.active:
        return 'Повітряна тривога!\nБудь ласка, пройдіть до укриття';
      case AlertStatus.partial:
        // ignore: lines_longer_than_80_chars
        return 'Часткова тривога в районах чи громадах\nБудь ласка, пройдіть до укриття';
      case AlertStatus.unactive:
        return 'Немає тривоги';
      case AlertStatus.none:
      case null:
        return null;
    }
  }
}
