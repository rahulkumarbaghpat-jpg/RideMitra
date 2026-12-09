
import 'package:flutter/material.dart';

void main() {
  runApp(const RideMitraApp());
}

class RideMitraApp extends StatelessWidget {
  const RideMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RideMitra',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F5B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8F6),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tab = 0;
  bool hindi = true;

  void changeTab(int value) {
    setState(() => tab = value);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        hindi: hindi,
        onBook: () => changeTab(1),
        onShare: () => changeTab(2),
      ),
      RidePage(hindi: hindi),
      SharePage(hindi: hindi),
      ProfilePage(hindi: hindi),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.local_taxi, color: Color(0xFF087F5B)),
            SizedBox(width: 8),
            Text(
              'RideMitra',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF087F5B),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => hindi = !hindi);
            },
            child: Text(hindi ? 'English' : 'हिंदी'),
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: changeTab,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: hindi ? 'होम' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_taxi_outlined),
            label: hindi ? 'राइड' : 'Ride',
          ),
          NavigationDestination(
            icon: const Icon(Icons.people_outline),
            label: hindi ? 'शेयर' : 'Carpool',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: hindi ? 'प्रोफ़ाइल' : 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool hindi;
  final VoidCallback onBook;
  final VoidCallback onShare;

  const HomePage({
    super.key,
    required this.hindi,
    required this.onBook,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF087F5B),
                Color(0xFF16A085),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hindi
                    ? 'आपकी हर यात्रा का साथी'
                    : 'Your partner for every journey',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                hindi
                    ? 'टैक्सी बुक करें या अपनी यात्रा शेयर करें।'
                    : 'Book a cab or share your journey.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 18),
              const Icon(
                Icons.map_outlined,
                size: 72,
                color: Colors.white70,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          hindi ? 'आप क्या करना चाहते हैं?' : 'What would you like to do?',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ActionCard(
          icon: Icons.local_taxi,
          title: hindi ? 'टैक्सी बुक करें' : 'Book a Taxi',
          subtitle: hindi ? 'अपनी मंजिल चुनें' : 'Choose your destination',
          onTap: onBook,
        ),
        ActionCard(
          icon: Icons.people,
          title: hindi ? 'राइड शेयर करें' : 'Share a Ride',
          subtitle: hindi ? 'दूसरे यात्रियों के साथ जाएँ' : 'Travel with other passengers',
          onTap: onShare,
        ),
      ],
    );
  }
}

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: const Color(0xFFE2F4EC),
          child: Icon(icon, color: const Color(0xFF087F5B)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 17),
        onTap: onTap,
      ),
    );
  }
}

class RidePage extends StatefulWidget {
  final bool hindi;

  const RidePage({super.key, required this.hindi});

  @override
  State<RidePage> createState() => _RidePageState();
}

class _RidePageState extends State<RidePage> {
  final fromController = TextEditingController();
  final toController = TextEditingController();
  String payment = 'UPI';

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hindi = widget.hindi;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          hindi ? 'अपनी राइड बुक करें' : 'Book Your Ride',
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 22),
        TextField(
          controller: fromController,
          decoration: InputDecoration(
            labelText: hindi ? 'कहाँ से जाना है?' : 'Pickup Location',
            prefixIcon: const Icon(Icons.my_location),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: toController,
          decoration: InputDecoration(
            labelText: hindi ? 'कहाँ जाना है?' : 'Destination',
            prefixIcon: const Icon(Icons.location_on),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          hindi ? 'भुगतान का तरीका' : 'Payment Method',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        RadioListTile<String>(
          title: const Text('UPI'),
          value: 'UPI',
          groupValue: payment,
          onChanged: (v) => setState(() => payment = v!),
        ),
        RadioListTile<String>(
          title: Text(hindi ? 'नकद (Cash)' : 'Cash'),
          value: 'Cash',
          groupValue: payment,
          onChanged: (v) => setState(() => payment = v!),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () {
            if (fromController.text.trim().isEmpty ||
                toController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    hindi
                        ? 'कृपया दोनों स्थान भरें।'
                        : 'Please enter both locations.',
                  ),
                ),
              );
              return;
            }

            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(hindi ? 'राइड विवरण' : 'Ride Details'),
                content: Text(
                  '${hindi ? "यहाँ से" : "From"}: ${fromController.text}\n'
                  '${hindi ? "यहाँ तक" : "To"}: ${toController.text}\n'
                  '${hindi ? "भुगतान" : "Payment"}: $payment\n\n'
                  '${hindi ? "यह डेमो बुकिंग है।" : "This is a demo booking."}',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          },
          icon: const Icon(Icons.local_taxi),
          label: Text(hindi ? 'राइड बुक करें' : 'Book Ride'),
        ),
      ],
    );
  }
}

class SharePage extends StatelessWidget {
  final bool hindi;

  const SharePage({super.key, required this.hindi});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.people_alt_outlined,
              size: 80,
              color: Color(0xFF087F5B),
            ),
            const SizedBox(height: 20),
            Text(
              hindi ? 'अपनी यात्रा शेयर करें' : 'Share Your Journey',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hindi
                  ? 'एक ही रास्ते पर जाने वाले यात्रियों के साथ सफर करें।'
                  : 'Travel together with passengers going your way.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      hindi
                          ? 'राइड शेयर सुविधा जल्द उपलब्ध होगी।'
                          : 'Ride sharing will be available soon.',
                    ),
                  ),
                );
              },
              child: Text(hindi ? 'शुरू करें' : 'Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final bool hindi;

  const ProfilePage({super.key, required this.hindi});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(
          radius: 42,
          backgroundColor: Color(0xFFE2F4EC),
          child: Icon(
            Icons.person,
            size: 48,
            color: Color(0xFF087F5B),
          ),
        ),
        const SizedBox(height: 18),
        Center(
          child: Text(
            hindi ? 'RideMitra उपयोगकर्ता' : 'RideMitra User',
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 25),
        ListTile(
          leading: const Icon(Icons.payment),
          title: Text(hindi ? 'भुगतान: UPI और Cash' : 'Payment: UPI and Cash'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(hindi ? 'भाषा: हिंदी और English' : 'Language: Hindi and English'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('RideMitra MVP'),
          subtitle: Text(
            hindi ? 'शुरुआती संस्करण' : 'Initial version',
          ),
        ),
      ],
    );
  }
}


