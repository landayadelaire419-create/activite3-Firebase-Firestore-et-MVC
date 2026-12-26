import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  Widget _image(String chemin) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(chemin, height: 100, fit: BoxFit.cover),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _image('assets/images/service1.jpg'),
        _image('assets/images/service2.jpg'),
      ],
    );
  }
}