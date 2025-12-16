import 'package:flutter/material.dart';
import '../ui/pages/login_page.dart';
import '../ui/pages/monster_selector_page.dart';

final routes = <String, WidgetBuilder>{
  '/': (_) => const LoginPage(),
  '/monsters': (_) => const MonsterSelectorPage(),
};