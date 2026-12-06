import 'package:flutter/material.dart';

class IdentiteMarque extends StatelessWidget {
  final double tailleLogo;
  final bool inverse;

  const IdentiteMarque({
    super.key,
    this.tailleLogo = 112,
    this.inverse = false,
  });

  @override
  Widget build(BuildContext context) {
    final couleurNom = inverse ? Colors.white : const Color(0xFF0A2148);
    final couleurAccroche = inverse
        ? const Color(0xFFE6F4FA)
        : const Color(0xFF607487);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/sanaye3i_logo.png',
          width: tailleLogo,
          height: tailleLogo,
        ),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(
            style: TextStyle(
              color: couleurNom,
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
            children: [
              const TextSpan(text: 'Sanaye'),
              TextSpan(
                text: '3i',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Artisans de confiance, partout au Maroc',
          textAlign: TextAlign.center,
          style: TextStyle(color: couleurAccroche, fontSize: 13),
        ),
      ],
    );
  }
}
