import 'package:flutter/material.dart';

class Horaires extends StatelessWidget {
  final Map<String, String> horaires;
  const Horaires({super.key, required this.horaires});

  @override
  Widget build(BuildContext context) => const Text('Horaires (à faire par D)');
}
