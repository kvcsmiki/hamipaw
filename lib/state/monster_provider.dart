import 'package:flutter/material.dart';
import '../models/monster.dart';
import '../services/monster_service.dart';

class MonsterProvider extends ChangeNotifier {
  final MonsterService _service = MonsterService();
  List<Monster> monsters = [];

  Future<void> init() async {
    monsters = await _service.load();
    notifyListeners();
  }

  void addMonster(Monster m) {
    monsters.add(m);
    _service.save(monsters);
    notifyListeners();
  }

  void addXp(Monster m, int xp) {
    _service.addXp(m, xp);
    _service.save(monsters);
    notifyListeners();
  }

  void useCookie(Monster m) {
    if (m.cookies > 0) {
      _service.addXp(m, 1);
      m.cookies--;
      _service.save(monsters);
      notifyListeners();
    }
  }
}
