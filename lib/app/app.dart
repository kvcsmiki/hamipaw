import 'package:flutter/material.dart';
import '../state/monster_provider.dart';
import 'routes.dart';
import 'package:provider/provider.dart';

class CookieMonsterApp extends StatelessWidget {
  const CookieMonsterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MonsterProvider()..init(),
      child: MaterialApp(
        title: 'Hami paw',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        routes: routes,
        initialRoute: '/',
      ),
    );
  }
}