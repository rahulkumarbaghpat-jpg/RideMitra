import 'package:flutter/material.dart';

void main() => runApp(const RideMitraApp());

class RideMitraApp extends StatelessWidget {
  const RideMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RideMitra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int tab = 0;
  bool hindi = true;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(hindi: hindi, onBook: () => setState(() => tab = 1),
          onShare: () => setState(() => tab = 2)),
      BookingPage(hindi: hindi),
      CarpoolPage(hindi: hindi),
      ProfilePage(hindi: hindi, onLanguage: () => setState(() => hindi = !hindi)),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          const Icon(Icons.directions_car_filled, color: Color(0xFF087F5B)),
          const SizedBox(width: 8),
          const Text('RideMitra', style: TextStyle(fontWeight: FontWeight.w800)),
        ]),
        actions: [
          TextButton(
            onPressed: () => setState(() => hindi = !hindi),
            child: Text(hindi ? 'EN' : 'हिं', style: const TextStyle(fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: hindi ? 'होम' : 'Home'),
          NavigationDestination(icon: const Icon(Icons.local_taxi_outlined), label: hindi ? 'राइड' : 'Ride'),
          NavigationDestination(icon: const Icon(Icons.people_outline), label: hindi ? 'शेयर' : 'Carpool'),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: hindi ? 'प्रोफ़ाइल' : 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool hindi;
  final VoidCallback onBook, onShare;
  const HomePage({super.key, required this.hindi, required this.onBook, required this.onShare});

  @override
  Widget build(BuildContext context) {
    final title = hindi ? 'आपकी हर यात्रा का साथी' : 'Your partner for every journey';
    return ListView(padding: const EdgeInsets.all(18), children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF087F5B), Color(0xFF16A085)]),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(hindi ? 'टैक्सी बुक करें या अपनी यात्रा शेयर करें।' : 'Book a cab or share your journey.',
              style: const TextStyle(color: Colors.white, fontSize: 15)),
          const SizedBox(height: 18),
          const Icon(Icons.map_outlined, size: 72, color: Colors.white70),
        ]),
      ),
      const SizedBox(height: 22),
      Text(hindi ? 'आप क्या करना चाहते हैं?' : 'What would you like to do?',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      FeatureCard(icon: Icons.local_taxi, title: hindi ? 'राइड बुक करें' : 'Book a ride',
          subtitle: hindi ? 'बाइक, ऑटो या कैब' : 'Bike, auto or cab', onTap: onBook),
      FeatureCard(icon: Icons.groups, title: hindi ? 'राइड शेयर करें' : 'Share a ride',
          subtitle: hindi ? 'शहर से शहर तक साथ यात्रा करें' : 'Travel together city to city', onTap: onShare),
      const SizedBox(height: 12),
      Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
        const Icon(Icons.verified_user_outlined, color: Color(0xFF087F5B), size: 30),
        const SizedBox(width: 12),
        Expanded(child: Text(hindi ? 'सुरक्षित यात्रा के लिए ड्राइवर और वाहन की जानकारी जाँचें।'
            : 'Check driver and vehicle details before travelling.')),
      ]))),
    ]);
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const FeatureCard({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: ListTile(
      contentPadding: const EdgeInsets.all(14),
      leading: CircleAvatar(radius: 27, backgroundColor: const Color(0xFFE0F2EB),
          child: Icon(icon, color: const Color(0xFF087F5B), size: 28)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 17),
      onTap: onTap,
    ),
  );
}

class BookingPage extends StatefulWidget {
  final bool hindi;
  const BookingPage({super.key, required this.hindi});
  @override
  State<BookingPage> createState() => _BookingPageState();
}
class _BookingPageState extends State<BookingPage> {
  String vehicle = 'Car';
  String payment = 'Cash';
  final from = TextEditingController();
  final to = TextEditingController();

  @override
  void dispose() { from.dispose(); to.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final hi = widget.hindi;
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(hi ? 'राइड बुक करें' : 'Book a ride', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      TextField(controller: from, decoration: InputDecoration(prefixIcon: const Icon(Icons.my_location), labelText: hi ? 'कहाँ से?' : 'Pickup location', border: const OutlineInputBorder())),
      const SizedBox(height: 12),
      TextField(controller: to, decoration: InputDecoration(prefixIcon: const Icon(Icons.location_on_outlined), labelText: hi ? 'कहाँ जाना है?' : 'Drop location', border: const OutlineInputBorder())),
      const SizedBox(height: 18),
      Text(hi ? 'वाहन चुनें' : 'Choose vehicle', style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Wrap(spacing: 8, children: ['Bike', 'Auto', 'Car'].map((v) => ChoiceChip(
        label: Text(v == 'Bike' ? (hi ? 'बाइक' : 'Bike') : v == 'Auto' ? (hi ? 'ऑटो' : 'Auto') : (hi ? 'कार' : 'Car')),
        selected: vehicle == v, onSelected: (_) => setState(() => vehicle = v),
      )).toList()),
      const SizedBox(height: 18),
      Text(hi ? 'पेमेंट का तरीका' : 'Payment method', style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      SegmentedButton<String>(
        segments: const [ButtonSegment(value: 'Cash', label: Text('Cash'), icon: Icon(Icons.money)),
          ButtonSegment(value: 'UPI', label: Text('UPI'), icon: Icon(Icons.account_balance))],
        selected: {payment}, onSelectionChanged: (s) => setState(() => payment = s.first),
      ),
      const SizedBox(height: 22),
      FilledButton.icon(onPressed: () {
        if (from.text.trim().isEmpty || to.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(hi ? 'कृपया पिकअप और ड्रॉप लोकेशन भरें।' : 'Enter pickup and drop locations.')));
          return;
        }
        showDialog(context: context, builder: (_) => AlertDialog(
          title: Text(hi ? 'डेमो रिक्वेस्ट तैयार' : 'Demo request ready'),
          content: Text('${from.text} → ${to.text}\n$vehicle • $payment\n\n${hi ? 'अभी यह डेमो है। लाइव ड्राइवर मैचिंग Firebase जोड़ने के बाद चालू होगी।' : 'This is a demo. Live driver matching will work after Firebase setup.'}'),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        ));
      }, icon: const Icon(Icons.search), label: Text(hi ? 'राइड खोजें' : 'Find a ride')),
      const SizedBox(height: 10),
      Text(hi ? 'नोट: यह शुरुआती UI डेमो है; अभी असली बुकिंग/पेमेंट नहीं होता।' : 'Note: This is an initial UI demo; real booking/payment is not enabled yet.',
          style: Theme.of(context).textTheme.bodySmall),
    ]);
  }
}

class CarpoolPage extends StatefulWidget {
  final bool hindi;
  const CarpoolPage({super.key, required this.hindi});
  @override
  State<CarpoolPage> createState() => _CarpoolPageState();
}
class _CarpoolPageState extends State<CarpoolPage> {
  final from = TextEditingController(), to = TextEditingController();
  final seats = TextEditingController(text: '2');
  String payment = 'Cash';
  @override
  void dispose() { from.dispose(); to.dispose(); seats.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final hi = widget.hindi;
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(hi ? 'राइड शेयर करें' : 'Carpool / Share a ride', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(hi ? 'अपनी यात्रा पोस्ट करें या खाली सीट खोजें।' : 'Post your journey or find an available seat.'),
      const SizedBox(height: 18),
      TextField(controller: from, decoration: InputDecoration(labelText: hi ? 'शहर जहाँ से' : 'From city', prefixIcon: const Icon(Icons.trip_origin), border: const OutlineInputBorder())),
      const SizedBox(height: 12),
      TextField(controller: to, decoration: InputDecoration(labelText: hi ? 'शहर जहाँ तक' : 'To city', prefixIcon: const Icon(Icons.flag_outlined), border: const OutlineInputBorder())),
      const SizedBox(height: 12),
      TextField(controller: seats, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: hi ? 'सीटों की संख्या' : 'Seats available / needed', border: const OutlineInputBorder())),
      const SizedBox(height: 16),
      Text(hi ? 'किराया बाँटने का तरीका' : 'Contribution method', style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      SegmentedButton<String>(segments: const [
        ButtonSegment(value: 'Cash', label: Text('Cash')),
        ButtonSegment(value: 'UPI', label: Text('UPI')),
      ], selected: {payment}, onSelectionChanged: (s) => setState(() => payment = s.first)),
      const SizedBox(height: 22),
      FilledButton.icon(onPressed: () {
        if (from.text.trim().isEmpty || to.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(hi ? 'दोनों शहर भरें।' : 'Enter both cities.')));
          return;
        }
        showDialog(context: context, builder: (_) => AlertDialog(
          title: Text(hi ? 'यात्रा की जानकारी तैयार' : 'Trip details ready'),
          content: Text('${from.text} → ${to.text}\nSeats: ${seats.text} • $payment\n\n${hi ? 'लाइव राइड लिस्टिंग Firebase जोड़ने के बाद उपलब्ध होगी।' : 'Live trip listings will be available after Firebase setup.'}'),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        ));
      }, icon: const Icon(Icons.add_road), label: Text(hi ? 'यात्रा खोजें / पोस्ट करें' : 'Search / Post trip')),
    ]);
  }
}

class ProfilePage extends StatelessWidget {
  final bool hindi;
  final VoidCallback onLanguage;
  const ProfilePage({super.key, required this.hindi, required this.onLanguage});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    CircleAvatar(radius: 38, backgroundColor: const Color(0xFFE0F2EB),
      child: const Icon(Icons.person, size: 42, color: Color(0xFF087F5B))),
    const SizedBox(height: 12),
    Center(child: Text(hindi ? 'RideMitra यूज़र' : 'RideMitra User', style: Theme.of(context).textTheme.titleLarge)),
    const SizedBox(height: 18),
    Card(child: ListTile(leading: const Icon(Icons.language), title: Text(hindi ? 'भाषा बदलें / Switch language' : 'Switch language / भाषा बदलें'), trailing: const Icon(Icons.chevron_right), onTap: onLanguage)),
    Card(child: ListTile(leading: const Icon(Icons.drive_eta_outlined), title: Text(hindi ? 'ड्राइवर बनें' : 'Become a driver'), subtitle: Text(hindi ? 'ड्राइवर रजिस्ट्रेशन अगले चरण में' : 'Driver registration in next phase'))),
    Card(child: ListTile(leading: const Icon(Icons.support_agent), title: Text(hindi ? 'सहायता' : 'Help & support'), subtitle: const Text('Support details to be configured'))),
    const SizedBox(height: 12),
    Text(hindi ? 'MVP प्रीव्यू • वर्जन 0.1.0' : 'MVP Preview • Version 0.1.0', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
  ]);
}
