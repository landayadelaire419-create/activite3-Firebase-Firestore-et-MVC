import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_titre.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final RedacteurController controller = RedacteurController();

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pink),
              child: Text('Magazine Infos',
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () => _ouvrir(
                  context, AjoutRedacteurPage(controller: controller)),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des Rédacteurs'),
              onTap: () => _ouvrir(
                  context, RedacteurInfoPage(controller: controller)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/images/couverture.jpg',
                height: 220, fit: BoxFit.cover),
            const SectionTitre(),
            const SectionTexte(),
            const SectionIcone(),
            const SectionService(),
          ],
        ),
      ),
    );
  }
}