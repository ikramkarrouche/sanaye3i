import 'package:flutter/material.dart';

class Etoiles extends StatelessWidget {
  final double note;
  final double taille;
  final ValueChanged<int>? onChoix; // si non nul, les étoiles sont cliquables

  const Etoiles({super.key, required this.note, this.taille = 20, this.onChoix});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final n = i + 1;
        final IconData icone;
        if (note >= n) {
          icone = Icons.star;
        } else if (note >= n - 0.5) {
          icone = Icons.star_half;
        } else {
          icone = Icons.star_border;
        }
        final etoile = Icon(icone, color: Colors.amber, size: taille);
        if (onChoix == null) return etoile;
        return GestureDetector(
          onTap: () => onChoix!(n),
          child: Padding(padding: const EdgeInsets.all(2), child: etoile),
        );
      }),
    );
  }
}