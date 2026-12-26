import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;
  const SupprimerRedacteurPage(
      {super.key, required this.redacteur, required this.controller});

  Future<void> _supprimer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      await showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Suppression réussie'),
          content: Text('Le rédacteur "${redacteur.nom}" a été supprimé.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (context.mounted) Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Erreur : $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber, size: 80, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Voulez-vous vraiment supprimer le rédacteur "${redacteur.nom}" ?',
              textAlign: TextAlign.center,
            ),
            Text('Spécialité : ${redacteur.specialite}'),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.delete),
              label: const Text('Supprimer le rédacteur'),
              onPressed: () => _supprimer(context),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }
}