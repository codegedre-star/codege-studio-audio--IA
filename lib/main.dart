
import 'package:flutter/material.dart';

void main() {
  runApp(const CodegeStudio());
}

class CodegeStudio extends StatelessWidget {
  const CodegeStudio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CODEGE STUDIO AUDIO IA',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF10101A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B5CFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const StudioHome(),
    );
  }
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});

  @override
  State<StudioHome> createState() => _StudioHomeState();
}

class _StudioHomeState extends State<StudioHome> {
  int selected = 0;

  final List<String> styles = [
    'Rap', 'Gospel', 'Rumba congolaise',
    'Afrobeat', 'Amapiano', 'Zouk', 'R&B',
  ];

  Widget feature(IconData icon, String title, String subtitle) {
    return Card(
      color: const Color(0xFF202033),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF5633A5),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title : module à construire')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CODEGE STUDIO',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF191527),
        actions: const [
          Padding(
            padding: EdgeInsets.all(12),
            child: Icon(Icons.graphic_eq, color: Colors.purpleAccent),
          ),
        ],
      ),
      body: selected == 0
          ? SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF673AB7), Color(0xFF24133F)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.headphones, size: 42),
                        SizedBox(height: 15),
                        Text(
                          'Ton studio musical IA',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text('Crée. Enregistre. Mixe. Partage.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  const Text('Créer avec l’intelligence artificielle',
                      style: TextStyle(fontSize: 19,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  feature(Icons.auto_awesome, 'Créer une chanson',
                      'Générer une musique avec IA'),
                  feature(Icons.record_voice_over, 'Voix IA',
                      'Créer des voix chantées'),
                  feature(Icons.music_note, 'Beat Maker',
                      'Créer tes propres instrumentales'),
                  const SizedBox(height: 20),
                  const Text('Mon studio audio',
                      style: TextStyle(fontSize: 19,
                          fontWeight: FontWeight.bold)),
                  feature(Icons.mic, 'Enregistrer ma voix',
                      'Enregistrement audio'),
                  feature(Icons.tune, 'Mixage et mastering',
                      'Améliorer la qualité du son'),
                  feature(Icons.multitrack_audio, 'Séparer les pistes',
                      'Isoler voix et instruments'),
                  feature(Icons.download, 'Exporter ma musique',
                      'MP3 et WAV'),
                  const SizedBox(height: 20),
                  const Text('Choisis ton style musical',
                      style: TextStyle(fontSize: 19,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: styles.map((style) {
                      return Chip(
                        label: Text(style),
                        backgroundColor: const Color(0xFF30234B),
                      );
                    }).toList(),
                  ),
                ],
              ),
            )
          : Center(
              child: Text(
                selected == 1 ? 'Créer une musique'
                    : selected == 2 ? 'Mes enregistrements'
                    : 'Mes projets',
                style: const TextStyle(fontSize: 23,
                    fontWeight: FontWeight.bold),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (index) {
          setState(() => selected = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome), label: 'Créer'),
          NavigationDestination(
            icon: Icon(Icons.mic), label: 'Studio'),
          NavigationDestination(
            icon: Icon(Icons.folder), label: 'Projets'),
        ],
      ),
    );
  }
}
