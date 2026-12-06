import 'package:flutter/material.dart';

class Etoiles extends StatelessWidget {
  final double note;
  final double taille;
  final ValueChanged<int>? onChoix;
  const Etoiles({super.key, required this.note, this.taille = 20, this.onChoix});

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
