import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/monster.dart';
import '../../state/monster_provider.dart';

class AdventurePage extends StatelessWidget {
  final Monster monster;
  const AdventurePage(this.monster, {super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<MonsterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Kaland')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Vad Szörny'),
            trailing: ElevatedButton(
              child: const Text('Megtámad'),
              onPressed: () {
                provider.addXp(monster, 10);
                Navigator.pop(context);
              },
            ),
          )
        ],
      ),
    );
  }
}
