import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

// GANTI 2 BARIS INI AJA
const int ZEGO_APP_ID = 1234567890;
const String ZEGO_APP_SIGN = "PASTE_APPSIGN_KAMU_DISINI";

void main() => runApp(const PontiJodohApp());

class UserJodoh {
  final String phone, name, city, status, bio;
  final int age;
  final IconData icon;
  final Color color;
  UserJodoh({required this.phone, required this.name, required this.city, required this.status, required this.bio, required this.age, required this.icon, required this.color});
}

class Store {
  static String? myPhone, myName;
  static Set<String> blocked = {'089999999999'};
  static Set<String> myLikes = {};
  static Set<String> matched = {};
  static List<UserJodoh> users = [
    UserJodoh(phone: '081256781111', name: 'Syarifah, 24', city: 'Pontianak Selatan', status: 'Lajang', bio: 'Suka ngopi, cari yang serius.', age: 24, icon: Icons.face_3, color: Colors.pink),
    UserJodoh(phone: '085245672222', name: 'Rendra, 27', city: 'Singkawang', status: 'Lajang', bio: 'Kerja wiraswasta, siap serius.', age: 27, icon: Icons.face, color: Colors.indigo),
    UserJodoh(phone: '081345673333', name: 'Putri, 23', city: 'Kubu Raya', status: 'Lajang', bio: 'Suka masak, cari teman hidup.', age: 23, icon: Icons.face_6, color: Colors.orange),
  ];
}

class PontiJodohApp extends StatelessWidget {
  const PontiJodohApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'PontiJodoh', debugShowCheckedModeBanner: false, theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink), useMaterial3: true), home: const LoginJodoh());
  }
}

class LoginJodoh extends StatefulWidget { const LoginJodoh({super.key}); @override State<LoginJodoh> createState() => _LoginJodohState(); }
class _LoginJodohState extends State<LoginJodoh> {
  final phoneC = TextEditingController();
  final nameC = TextEditingController();
  final ageC = TextEditingController();
  String status = 'Lajang';
  bool fotoDipilih = false;
  void login() {
    final phone = phoneC.text.trim();
    final age = int.tryParse(ageC.text.trim()) ?? 0;
    if (phone.length < 9) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nomor HP tidak valid'))); return; }
    if (!fotoDipilih) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wajib pilih Foto Profil'))); return; }
    if (age < 18) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Maaf, PontiJodoh khusus 18+'))); return; }
    if (Store.blocked.contains(phone)) { showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Nomor Diblokir'), content: Text('Nomor $phone diblokir dan tidak bisa login lagi.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))])); return; }
    Store.myPhone = phone; Store.myName = nameC.text.isEmpty ? 'Warga Ponti' : nameC.text;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainJodoh()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Icon(Icons.favorite, size: 70, color: Colors.pink), const SizedBox(height: 10),
      const Text('PontiJodoh', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.pink)),
      const Text('Cari Jodoh Pontianak & Kalbar\nKhusus 18+ • Serius • Sopan', textAlign: TextAlign.center),
      const SizedBox(height: 24),
      const Text('1. Pilih Foto Profil (Wajib)', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8),
      Row(children: List.generate(3, (i) => GestureDetector(onTap: () => setState(() => fotoDipilih = true), child: Container(margin: const EdgeInsets.only(right: 10), padding: const EdgeInsets.all(12), decoration: BoxDecoration(border: Border.all(color: fotoDipilih ? Colors.pink : Colors.grey), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.person, size: 30, color: Colors.pink))))),
      const SizedBox(height: 16),
      TextField(controller: phoneC, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: 'Nomor HP', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
      const SizedBox(height: 12),
      TextField(controller: nameC, decoration: InputDecoration(labelText: 'Nama Panggilan', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
      const SizedBox(height: 12),
      TextField(controller: ageC, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Umur (Wajib 18+)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
      const SizedBox(height: 12),
      DropdownButtonFormField(value: status, items: ['Lajang', 'Duda', 'Janda'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => status = v!), decoration: InputDecoration(labelText: 'Status', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
      const SizedBox(height: 20),
      ElevatedButton(onPressed: login, style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)), child: const Text('MASUK PONTIJODOH', style: TextStyle(fontWeight: FontWeight.bold))),
    ]))));
  }
}

class MainJodoh extends StatefulWidget { const MainJodoh({super.key}); @override State<MainJodoh> createState() => _MainJodohState(); }
class _MainJodohState extends State<MainJodoh> {
  int idx = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [const BerandaJodoh(), const MatchPage(), const IklanPage()];
    return Scaffold(appBar: AppBar(title: const Text('PontiJodoh'), backgroundColor: Colors.pink, foregroundColor: Colors.white), body: pages[idx], bottomNavigationBar: NavigationBar(selectedIndex: idx, onDestinationSelected: (i) => setState(() => idx = i), destinations: const [NavigationDestination(icon: Icon(Icons.favorite), label: 'Cari Jodoh'), NavigationDestination(icon: Icon(Icons.chat), label: 'Match & Chat'), NavigationDestination(icon: Icon(Icons.campaign), label: 'Iklan')]));
  }
}

class BerandaJodoh extends StatefulWidget { const BerandaJodoh({super.key}); @override State<BerandaJodoh> createState() => _BerandaJodohState(); }
class _BerandaJodohState extends State<BerandaJodoh> {
  void blokir(UserJodoh u) { setState(() => Store.blocked.add(u.phone)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Nomor ${u.phone} diblokir'), backgroundColor: Colors.red)); }
  @override
  Widget build(BuildContext context) {
    final list = Store.users.where((u) => !Store.blocked.contains(u.phone) && u.phone != Store.myPhone).toList();
    return ListView(padding: const EdgeInsets.all(16), children: list.map((u) {
      return Card(margin: const EdgeInsets.only(bottom: 14), child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [CircleAvatar(radius: 28, backgroundColor: u.color, child: Icon(u.icon, color: Colors.white, size: 30)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(u.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), Text('${u.city} • ${u.status} • ${u.age} th', style: const TextStyle(color: Colors.grey))]))]),
        const SizedBox(height: 8), Text(u.bio), const SizedBox(height: 10),
        Row(children: [OutlinedButton.icon(onPressed: () => blokir(u), icon: const Icon(Icons.block, size: 16, color: Colors.red), label: const Text('Blokir', style: TextStyle(color: Colors.red))), const Spacer(), OutlinedButton(onPressed: () => setState(() => Store.myLikes.remove(u.phone)), child: const Text('Lewati')), const SizedBox(width: 8), ElevatedButton.icon(onPressed: () { setState(() { Store.myLikes.add(u.phone); Store.matched.add(u.phone); }); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Kamu & ${u.name} MATCH! Bisa Chat & Video Call'), backgroundColor: Colors.pink)); }, icon: const Icon(Icons.favorite, size: 16), label: const Text('Suka'), style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white))]),
      ])));
    }).toList());
  }
}

class MatchPage extends StatelessWidget { const MatchPage({super.key}); @override Widget build(BuildContext context) {
  final matchedUsers = Store.users.where((u) => Store.matched.contains(u.phone)).toList();
  if (matchedUsers.isEmpty) return const Center(child: Padding(padding: EdgeInsets.all(24), child: Text('Belum ada Match.\nSuka dulu profil di Beranda Jodoh.', textAlign: TextAlign.center)));
  return ListView(padding: const EdgeInsets.all(12), children: matchedUsers.map((u) => Card(child: ListTile(leading: CircleAvatar(backgroundColor: u.color, child: Icon(u.icon, color: Colors.white)), title: Text(u.name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text('${u.city} • MATCH! Bisa Video Call'), trailing: Row(mainAxisSize: MainAxisSize.min, children: [IconButton(icon: const Icon(Icons.chat, color: Colors.pink), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatPage(target: u)))), IconButton(icon: const Icon(Icons.videocam, color: Colors.green), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VideoCallPage(target: u))))])))).toList());
}}

class ChatPage extends StatefulWidget { final UserJodoh target; const ChatPage({super.key, required this.target}); @override State<ChatPage> createState() => _ChatPageState(); }
class _ChatPageState extends State<ChatPage> {
  final c = TextEditingController(); List<String> msgs = ['Halo, salam kenal!'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(widget.target.name), backgroundColor: Colors.pink, foregroundColor: Colors.white, actions: [IconButton(icon: const Icon(Icons.videocam), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VideoCallPage(target: widget.target))))]), body: Column(children: [Expanded(child: ListView(padding: const EdgeInsets.all(16), children: msgs.map((m) => Align(alignment: Alignment.centerRight, child: Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(14)), child: Text(m, style: const TextStyle(color: Colors.white))))).toList())), Padding(padding: const EdgeInsets.all(8), child: Row(children: [Expanded(child: TextField(controller: c, decoration: InputDecoration(hintText: 'Tulis pesan sopan...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(24))))), const SizedBox(width: 8), CircleAvatar(backgroundColor: Colors.pink, child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: () { if (c.text.isEmpty) return; setState(() => msgs.add(c.text)); c.clear(); }))]))]));
  }
}

class VideoCallPage extends StatelessWidget {
  final UserJodoh target;
  const VideoCallPage({super.key, required this.target});
  @override
  Widget build(BuildContext context) {
    final callID = 'jodoh_${Store.myPhone}_${target.phone}';
    return ZegoUIKitPrebuiltCall(appID: ZEGO_APP_ID, appSign: ZEGO_APP_SIGN, userID: Store.myPhone ?? 'user', userName: Store.myName ?? 'Pengguna', callID: callID, config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall());
  }
}

class IklanPage extends StatelessWidget { const IklanPage({super.key}); @override Widget build(BuildContext context) {
  return ListView(padding: const EdgeInsets.all(16), children: [Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Pembayaran Iklan (DANA)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)), SizedBox(height: 8), Text('Nomor DANA: 082151168714\nAtas Nama: NOVIARTO', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('Paket 1 Bulan: Rp 100.000\nPaket 3 Bulan: Rp 250.000\nIklan tayang setelah di-ACC Admin.')])), const SizedBox(height: 16), const Text('Pasang Iklan Usaha Kamu', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 8), const Text('Hubungi Admin via Chat untuk ACC iklan setelah transfer ke DANA di atas.', style: TextStyle(color: Colors.grey))]);
}}
