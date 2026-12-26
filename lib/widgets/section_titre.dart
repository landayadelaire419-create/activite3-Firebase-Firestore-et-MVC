import 'package:flutter/material.dart';

class SectionTitre extends StatelessWidget {
  const SectionTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bienvenue au Magazine Infos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text("Votre magazine numérique, votre source d'inspiration"),
        ],
      ),
    );
  }
}