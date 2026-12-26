import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'views/page_accueil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    // Test dans Chrome
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyCqljx74m5FMamUGzVQvfP55Maw-sLvpWo',
        appId: '1:514894351319:web:9f612fc6fd3c182ef09992',
        messagingSenderId: '514894351319',
        projectId: 'activitefirebase-2254c',
      ),
    );
  } else {
    // Android : lit google-services.json
    await Firebase.initializeApp();
  }
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.pink),
      home: PageAccueil(),
    );
  }
}