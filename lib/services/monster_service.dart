import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/monster.dart';
import '../utils/date_utils.dart';

class MonsterService {

  Future<List<Monster>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('monsters') ?? [];
    final monsters = list.map((e) =>
      Monster.fromJson(jsonDecode(e))).toList();

    for (final m in monsters) {
      grantDailyCookies(m);
    }
    return monsters;
  }

  Future<void> save(List<Monster> monsters) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
      'monsters',
      monsters.map((m) => jsonEncode(m.toJson())).toList(),
    );
  }

  void addXp(Monster m, int xp) {
    m.xp += xp;
    if (m.xp >= m.xpNeeded) {
      m.xp -= m.xpNeeded;
      m.level++;
      m.cookies += 10;
      m.xpNeeded = (m.xpNeeded * 1.2).round();
    }
  }

  void grantDailyCookies(Monster m) {
    final days = daysBetween(m.lastCookieDate, DateTime.now());
    if (days > 0) {
      m.cookies += days * 10;
      m.lastCookieDate = DateTime.now();
    }
  }
}
