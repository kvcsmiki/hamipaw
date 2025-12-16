import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/monster.dart';
import '../../state/monster_provider.dart';
import '../widgets/monster_view.dart';
import '../widgets/xp_bar.dart';
import 'adventure_page.dart';

class MonsterPage extends StatelessWidget {
  final Monster monster;
  const MonsterPage({super.key, required this.monster});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonsterProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(monster.name)),
      body: Column(
        children: [
          MonsterView(monster: monster),
          Text('Szint: ${monster.level}'),
          XpBar(monster: monster),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                child: const Text('Kaland'),
                onPressed: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AdventurePage(monster)));
                },
              ),
              ElevatedButton(
                onPressed: monster.cookies > 0
                    ? () => provider.useCookie(monster)
                    : null,
                child: Text('Süti (${monster.cookies})'),
              ),
            ],
          )
        ],
      ),
    );
  }
}
