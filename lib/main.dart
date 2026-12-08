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

  final List<int> _matched = [];
  final Map<int, List<Map<String, dynamic>>> _chats = {};

  void _nextProfile() {
    setState(() {
      _currentProfile = (_currentProfile + 1) % profiles.length;
    });
  }

  void _likeProfile() {
    final idx = _currentProfile;
    if (!_matched.contains(idx)) {
      _matched.add(idx);
      _chats[idx] = [
        {'text': 'Hai! Kita Match nih 🎉', 'isMe': false},
        {'text': 'Salam kenal ya! Kamu dari Pontianak mana?', 'isMe': false},
      ];
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('It\'s a Match dengan ${profiles[idx]['name']}! 🎉 Cek tab Chat!'),
      ),
    );
    setState(() {
      _selectedIndex = 2;
    });
    _nextProfile();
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
                    _likeProfile();
                  },
                  child: const Text('Suka Profil Ini ❤️'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHome() {
    final profile = profiles[_currentProfile];
    return Padding(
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
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          profile['bio'] ?? '',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Ketuk kartu untuk detail',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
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
                child: const Icon(Icons.close, color: Colors.red, size: 30),
              ),
              FloatingActionButton(
                heroTag: 'love',
                backgroundColor: Colors.pink,
                onPressed: _likeProfile,
                child: const Icon(Icons.favorite, color: Colors.white, size: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMatchList() {
    if (_matched.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 60, color: Colors.grey),
            SizedBox(height: 12),
            Text('Belum ada Match', style: TextStyle(fontSize: 18)),
            SizedBox(height: 6),
            Text('Like profil dulu biar bisa chat', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _matched.length,
      itemBuilder: (context, i) {
        final idx = _matched[i];
        final p = profiles[idx];
        return Card(
          child: ListTile(
            leading: Text(p['emoji'] ?? '🙂', style: const TextStyle(fontSize: 32)),
            title: Text(p['name'] ?? ''),
            subtitle: Text(p['city'] ?? ''),
            trailing: const Icon(Icons.chat, color: Colors.pink),
            onTap: () {
              setState(() => _selectedIndex = 2);
            },
          ),
        );
      },
    );
  }

  Widget _buildChatList() {
    if (_matched.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_outline, size: 60, color: Colors.grey),
            SizedBox(height: 12),
            Text('Belum ada Chat', style: TextStyle(fontSize: 18)),
            SizedBox(height: 6),
            Text('Like profil dulu biar bisa chat', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _matched.length,
      itemBuilder: (context, i) {
        final idx = _matched[i];
        final p = profiles[idx];
        final msgs = _chats[idx] ?? [];
        final last = msgs.isNotEmpty ? msgs.last['text'] as String : 'Mulai chat...';
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.pink.shade50,
              child: Text(p['emoji'] ?? '🙂', style: const TextStyle(fontSize: 22)),
            ),
            title: Text(p['name'] ?? ''),
            subtitle: Text(last, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatPage(
                    name: p['name'] ?? '',
                    emoji: p['emoji'] ?? '🙂',
                    initialMessages: List.from(msgs),
                  ),
                ),
              ).then((updated) {
                if (updated != null) {
                  setState(() {
                    _chats[idx] = updated as List<Map<String, dynamic>>;
                  });
                }
              });
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
          ? _buildHome()
          : _selectedIndex == 1
              ? _buildMatchList()
              : _buildChatList(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.pink,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Match'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String name;
  final String emoji;
  final List<Map<String, dynamic>> initialMessages;
  const ChatPage({
    super.key,
    required this.name,
    required this.emoji,
    required this.initialMessages,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late List<Map<String, dynamic>> messages;
  final TextEditingController _controller = TextEditingController();

  final List<String> autoReplies = [
    'Wah seru juga ya 😄',
    'Kamu di Pontianak mana? Aku di Pontianak Kota nih',
    'Suka kopi juga nggak? Nanti nongkrong bareng yuk ☕',
    'Haha lucu banget kamu 😂',
    'Boleh minta nomor WA? Biar enak chat-nya',
    'Lagi ngapain nih? Lagi santai ya?',
    'Wih, kita cocok nih kayaknya ❤️',
  ];

  @override
  void initState() {
    super.initState();
    messages = widget.initialMessages;
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add({'text': text, 'isMe': true});
      _controller.clear();
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        final reply = (autoReplies..shuffle()).first;
        messages.add({'text': reply, 'isMe': false});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, messages);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Text(widget.name),
            ],
          ),
          backgroundColor: Colors.pink.shade50,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, messages),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: messages.length,
                itemBuilder: (context, i) {
                  final m = messages[i];
                  final isMe = m['isMe'] as bool;
                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.pink : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        m['text'] as String,
                        style: TextStyle(color: isMe ? Colors.white : Colors.black),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Ketik pesan...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: Colors.pink,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _send,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
