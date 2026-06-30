enum MapUk {
  khmelnytskyi(3, 'Хмельницька область', 'assets/map/Khelnyska.png'),
  vinnytsia(4, 'Вінницька область', 'assets/map/Vinnytska.png'),
  rivne(5, 'Рівненська область', 'assets/map/Rivnenska.png'),
  volyn(8, 'Волинська область', 'assets/map/Volynska.png'),
  dnipropetrovsk(
    9,
    'Дніпропетровська область',
    'assets/map/Dnipropetrovska.png',
  ),
  zhytomyr(10, 'Житомирська область', 'assets/map/Zhitomirska.png'),
  zakarpattia(11, 'Закарпатська область', 'assets/map/Zakarpatska.png'),
  zaporizhzhia(12, 'Запорізька область', 'assets/map/Zaporizka.png'),
  ivanoFrankivsk(
    13,
    'Івано-Франківська область',
    'assets/map/Ivanj-frankivska.png',
  ),
  kyivRegion(14, 'Київська область', 'assets/map/Kyivska.png'),
  kirovohrad(15, 'Кіровоградська область', 'assets/map/KIrovogradska.png'),
  luhansk(16, 'Луганська область', 'assets/map/Luhanska.png'),
  mykolaiv(17, 'Миколаївська область', 'assets/map/Mukolayivska.png'),
  odesa(18, 'Одеська область', 'assets/map/Odeska.png'),
  poltava(19, 'Полтавська область', 'assets/map/Poltavska.png'),
  sumy(20, 'Сумська область', 'assets/map/Sumska.png'),
  ternopil(21, 'Тернопільська область', 'assets/map/Ternopilska.png'),
  kharkiv(22, 'Харківська область', 'assets/map/Kharkivska.png'),
  kherson(23, 'Херсонська область', 'assets/map/Khersonska.png'),
  cherkasy(24, 'Черкаська область', 'assets/map/Cherkaska.png'),
  chernihiv(25, 'Чернігівська область', 'assets/map/Chernihivska.png'),
  chernivtsi(26, 'Чернівецька область', 'assets/map/Chernivetska.png'),
  lviv(27, 'Львівська область', 'assets/map/Lvivska.png'),
  donetsk(28, 'Донецька область', 'assets/map/Donetska.png'),
  crimea(29, 'Автономна Республіка Крим', 'assets/map/Krym.png'),
  sevastopol(30, 'м. Севастополь', 'assets/map/Sevastopol.png'),
  kyivCity(31, 'м. Київ', 'assets/map/Kyiv.png');

  const MapUk(
    this.uid,
    this.title,
    this.overlayPath,
  );

  final int uid;
  final String title;
  final String overlayPath;

  static MapUk? fromUid(String title) {
    for (final region in MapUk.values) {
      if (region.title == title) return region;
    }

    return null;
  }
}
