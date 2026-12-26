import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  Widget _icone(IconData icone, String texte) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink),
        Text(texte, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _icone(Icons.phone, 'TEL'),
          _icone(Icons.mail, 'MAIL'),
          _icone(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }
}