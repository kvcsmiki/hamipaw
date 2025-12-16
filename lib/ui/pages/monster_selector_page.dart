import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/monster_provider.dart';
import 'create_monster_page.dart';
import 'monster_page.dart';

class MonsterSelectorPage extends StatelessWidget {
  const MonsterSelectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonsterProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Szörnyeid')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CreateMonsterPage()));
        },
      ),
      body: ListView.builder(
        itemCount: provider.monsters.length,
        itemBuilder: (_, i) {
          final m = provider.monsters[i];
          return ListTile(
            title: Text(m.name),
            subtitle: Text('Szint ${m.level}'),
            onTap: () {
              Navigator.push(context,
                MaterialPageRoute(builder: (_) => MonsterPage(monster: m)));
            },
          );
        },
      ),
    );
  }
}
