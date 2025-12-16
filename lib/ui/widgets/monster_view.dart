import 'package:flutter/material.dart';
import '../../models/monster.dart';

class MonsterView extends StatelessWidget {
  final Monster monster;
  const MonsterView({super.key, required this.monster});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Color(monster.color),
        shape: BoxShape.circle,
      ),
      child: const Center(child: Text('👾')),
    );
  }
}
