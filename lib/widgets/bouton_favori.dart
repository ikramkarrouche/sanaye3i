import 'package:flutter/material.dart';
import '../services/favoris_service.dart';

class BoutonFavori extends StatefulWidget {
  final String artisanId;
  const BoutonFavori({super.key, required this.artisanId});

  @override
  State<BoutonFavori> createState() => _BoutonFavoriState();
}

class _BoutonFavoriState extends State<BoutonFavori> {
  late final Stream<bool> _flux;

  @override
  void initState() {
    super.initState();
    _flux = FavorisService.estFavori(widget.artisanId);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: _flux,
      builder: (context, snapshot) {
        final favori = snapshot.data ?? false;
        return IconButton(
          icon: Icon(
            favori ? Icons.favorite : Icons.favorite_border,
            color: favori ? Colors.red : null,
          ),
          tooltip: favori ? 'Retirer des favoris' : 'Ajouter aux favoris',
          onPressed: () => favori
              ? FavorisService.retirer(widget.artisanId)
              : FavorisService.ajouter(widget.artisanId),
        );
      },
    );
  }
}