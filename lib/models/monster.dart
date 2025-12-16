class Monster {
  final String id;
  String name;
  int color;
  bool eye, mouth, eyebrow, horn;
  int level;
  int xp;
  int xpNeeded;
  int cookies;
  DateTime lastCookieDate;

  Monster({
    required this.id,
    required this.name,
    required this.color,
    this.eye = true,
    this.mouth = true,
    this.eyebrow = false,
    this.horn = false,
    this.level = 1,
    this.xp = 0,
    this.xpNeeded = 10,
    this.cookies = 10,
    DateTime? lastCookieDate,
  }) : lastCookieDate = lastCookieDate ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'color': color,
    'eye': eye,
    'mouth': mouth,
    'eyebrow': eyebrow,
    'horn': horn,
    'level': level,
    'xp': xp,
    'xpNeeded': xpNeeded,
    'cookies': cookies,
    'lastCookieDate': lastCookieDate.toIso8601String(),
  };

  static Monster fromJson(Map<String, dynamic> json) => Monster(
    id: json['id'],
    name: json['name'],
    color: json['color'],
    eye: json['eye'],
    mouth: json['mouth'],
    eyebrow: json['eyebrow'],
    horn: json['horn'],
    level: json['level'],
    xp: json['xp'],
    xpNeeded: json['xpNeeded'],
    cookies: json['cookies'],
    lastCookieDate: DateTime.parse(json['lastCookieDate']),
  );
}
