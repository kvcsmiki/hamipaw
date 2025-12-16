import 'package:flutter/material.dart';
import '../../models/monster.dart';

class XpBar extends StatelessWidget {
  final Monster monster;
  const XpBar({super.key, required this.monster});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LinearProgressIndicator(value: monster.xp / monster.xpNeeded),
        Text('${monster.xp} / ${monster.xpNeeded} XP'),
      ],
    );
  }
}
