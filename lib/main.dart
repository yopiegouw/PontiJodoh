import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PontiJodoh',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const PontiJodohHomePage(),
    );
  }
}

class PontiJodohHomePage extends StatefulWidget {
  const PontiJodohHomePage({super.key});

  @override
  State<PontiJodohHomePage> createState() => _PontiJodohHomePageState();
}

class _PontiJodohHomePageState extends State<PontiJodohHomePage> {
  int _selectedIndex = 0;
  int _currentProfile = 0;

  final List<Map<String, String>> profiles = [
    {
      'name': 'Sinta, 22',
      'city': 'Pontianak Kota • 2 km',
      'bio': 'Suka kopi, nongkrong di Alun-alun, cari yang serius.',
      'emoji': '👩',
    },
    {
      'name': 'Budi, 25',
      'city': 'Siantan • 5 km',
      'bio': 'Anak motor, suka jalan sore di waterfront.',
      'emoji': '👨',
    },
    {
      'name': 'Rina, 23',
      'city': 'Kubu Raya • 8 km',
      'bio': 'Suka kuliner, pecinta bubur pedas Pontianak.',
      'emoji': '👩‍🦰',
    },
  ];

  void _nextProfile() {
    setState(() {
      _currentProfile = (_currentProfile + 1) % profiles.length;
    });
  }

  void _showProfileDetail() {
    final p = profiles[_currentProfile];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  p['emoji'] ?? '🙂',
                  style: const TextStyle(fontSize: 60),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                p['name'] ?? '',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(p['city'] ?? ''),
              const SizedBox(height: 12),
              Text(p['bio'] ?? ''),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Kamu suka profil ini! ❤️'),
                      ),
                    );
                    _nextProfile();
                  },
                  child: const Text('Suka Profil Ini'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = profiles[_currentProfile];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PontiJodoh ❤️',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink.shade50,
      ),
      body: _selectedIndex == 0
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _showProfileDetail,
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                profile['emoji'] ?? '🙂',
                                style: const TextStyle(fontSize: 100),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                profile['name'] ?? '',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(profile['city'] ?? ''),
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(
                                  profile['bio'] ?? '',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Ketuk kartu untuk detail',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FloatingActionButton(
                        heroTag: 'nope',
                        backgroundColor: Colors.white,
                        onPressed: _nextProfile,
                        child: const Icon(
                          Icons.close,
                          color: Colors.red,
                          size: 30,
                        ),
                      ),
                      FloatingActionButton(
                        heroTag: 'love',
                        backgroundColor: Colors.pink,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('It\'s a Match! 🎉'),
                            ),
                          );
                          _nextProfile
