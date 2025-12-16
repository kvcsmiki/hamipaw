import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/monster.dart';
import '../../state/monster_provider.dart';

class CreateMonsterPage extends StatefulWidget {
  const CreateMonsterPage({super.key});

  @override
  State<CreateMonsterPage> createState() => _CreateMonsterPageState();
}

class _CreateMonsterPageState extends State<CreateMonsterPage> {
  final nameCtrl = TextEditingController();
  Color color = Colors.green;
  bool eye = true, mouth = true, eyebrow = false, horn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Új szörny')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Név')),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text('Szín: '),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      color = color == Colors.green ? Colors.blue : Colors.green;
                    });
                  },
                  child: CircleAvatar(backgroundColor: color),
                )
              ],
            ),
            CheckboxListTile(title: const Text('Szem'), value: eye, onChanged: (v)=> setState(()=> eye=v!)),
            CheckboxListTile(title: const Text('Száj'), value: mouth, onChanged: (v)=> setState(()=> mouth=v!)),
            CheckboxListTile(title: const Text('Szemöldök'), value: eyebrow, onChanged: (v)=> setState(()=> eyebrow=v!)),
            CheckboxListTile(title: const Text('Szarv'), value: horn, onChanged: (v)=> setState(()=> horn=v!)),
            const Spacer(),
            ElevatedButton(
              child: const Text('Létrehozás'),
              onPressed: () {
                final monster = Monster(
                  id: const Uuid().v4(),
                  name: nameCtrl.text,
                  color: color.value,
                  eye: eye,
                  mouth: mouth,
                  eyebrow: eyebrow,
                  horn: horn,
                );
                context.read<MonsterProvider>().addMonster(monster);
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
