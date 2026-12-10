import 'package:flutter/material.dart';

void main() {
  runApp(const RideMitraApp());
}

const green = Color(0xFF087F5B);
const lightGreen = Color(0xFFE5F5ED);
const bg = Color(0xFFF5F8F6);

class RideMitraApp extends StatelessWidget {
  const RideMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RideMitra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        scaffoldBackgroundColor: bg,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: green,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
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

  void goTo(int value) {
    setState(() => tab = value);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        hindi: hindi,
        onRide: () => goTo(1),
        onCarpool: () => goTo(2),
        onDriver: () => goTo(3),
      ),
      RidePage(hindi: hindi),
      CarpoolPage(hindi: hindi),
      DriverPage(hindi: hindi),
      ProfilePage(
        hindi: hindi,
        onLanguage: () => setState(() => hindi = !hindi),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.local_taxi, size: 30, color: green),
            SizedBox(width: 9),
            Text(
              'RideMitra',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 23,
                color: green,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => goTo(4),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: goTo,
        backgroundColor: Colors.white,
        indicatorColor: lightGreen,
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
            icon: const Icon(Icons.drive_eta_outlined),
            label: hindi ? 'ड्राइवर' : 'Driver',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: hindi ? 'प्रोफाइल' : 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatelessWidget {
  final bool hindi;
  final VoidCallback onRide;
  final VoidCallback onCarpool;
  final VoidCallback onDriver;

  const HomePage({
    super.key,
    required this.hindi,
    required this.onRide,
    required this.onCarpool,
    required this.onDriver,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(23),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [green, Color(0xFF16A085)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hindi
                    ? 'आपकी हर यात्रा का साथी!'
                    : 'Your partner for every journey!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                hindi
                    ? 'सुरक्षित सफर, सही किराया और अपनों जैसा साथ।'
                    : 'Safe rides, fair fares and friendly journeys.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 15),
              const Row(
                children: [
                  Icon(Icons.location_on, color: Colors.white),
                  SizedBox(width: 5),
                  Text(
                    'Ride Smart. Ride Together.',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        Text(
          hindi ? 'आप कहाँ जाना चाहते हैं?' : 'Where would you like to go?',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ActionCard(
          icon: Icons.local_taxi,
          title: hindi ? 'टैक्सी बुक करें' : 'Book a Taxi',
          subtitle: hindi ? 'अपनी मंजिल चुनें' : 'Choose your destination',
          onTap: onRide,
        ),
        ActionCard(
          icon: Icons.people,
          title: hindi ? 'राइड शेयर करें' : 'Share a Ride',
          subtitle: hindi ? 'साथ सफर करें, खर्च बचाएँ' : 'Share your journey and save',
          onTap: onCarpool,
        ),
        ActionCard(
          icon: Icons.drive_eta,
          title: hindi ? 'ड्राइवर बनें' : 'Become a Driver',
          subtitle: hindi ? 'अपनी कमाई शुरू करें' : 'Start earning',
          onTap: onDriver,
        ),
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const Icon(Icons.verified_user, color: green, size: 35),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  hindi
                      ? 'सुरक्षा और भरोसा हमारी पहली प्राथमिकता है।'
                      : 'Safety and trust are our first priority.',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// REUSABLE CARD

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
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(13),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: lightGreen,
          child: Icon(icon, color: green, size: 27),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

// TAXI BOOKING

class RidePage extends StatefulWidget {
  final bool hindi;

  const RidePage({super.key, required this.hindi});

  @override
  State<RidePage> createState() => _RidePageState();
}

class _RidePageState extends State<RidePage> {
  final from = TextEditingController();
  final to = TextEditingController();

  String vehicle = 'Mini';
  String payment = 'UPI';

  final Map<String, int> fares = {
    'Mini': 12,
    'Sedan': 16,
    'SUV': 22,
    'Bike': 7,
  };

  @override
  void dispose() {
    from.dispose();
    to.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hindi;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          h ? 'अपनी राइड बुक करें' : 'Book Your Ride',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: from,
          decoration: InputDecoration(
            labelText: h ? 'कहाँ से जाना है?' : 'Pickup Location',
            prefixIcon: const Icon(Icons.my_location, color: green),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: to,
          decoration: InputDecoration(
            labelText: h ? 'कहाँ जाना है?' : 'Destination',
            prefixIcon: const Icon(Icons.location_on, color: Colors.red),
          ),
        ),
        const SizedBox(height: 23),
        Text(
          h ? 'अपनी गाड़ी चुनें' : 'Choose Your Vehicle',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...[
          ['Mini', Icons.directions_car, '₹12/km'],
          ['Sedan', Icons.car_rental, '₹16/km'],
          ['SUV', Icons.airport_shuttle, '₹22/km'],
          ['Bike', Icons.two_wheeler, '₹7/km'],
        ].map((item) {
          return Card(
            color: Colors.white,
            child: RadioListTile<String>(
              value: item[0] as String,
              groupValue: vehicle,
              activeColor: green,
              onChanged: (v) => setState(() => vehicle = v!),
              secondary: Icon(item[1] as IconData, color: green),
              title: Text(item[0] as String),
              subtitle: Text(item[2] as String),
            ),
          );
        }),
        const SizedBox(height: 15),
        Text(
          h ? 'भुगतान का तरीका' : 'Payment Method',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: payment,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.payment),
          ),
          items: ['UPI', 'Cash'].map((p) {
            return DropdownMenuItem(value: p, child: Text(p));
          }).toList(),
          onChanged: (v) => setState(() => payment = v!),
        ),
        const SizedBox(height: 25),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: green,
            minimumSize: const Size(double.infinity, 55),
          ),
          onPressed: bookRide,
          icon: const Icon(Icons.local_taxi),
          label: Text(h ? 'राइड बुक करें' : 'Book Ride'),
        ),
        const SizedBox(height: 12),
        Text(
          h
              ? 'नोट: किराया और बुकिंग अभी डेमो हैं।'
              : 'Note: Fare and booking are currently demo features.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  void bookRide() {
    final h = widget.hindi;

    if (from.text.trim().isEmpty || to.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(h ? 'दोनों स्थान भरें।' : 'Enter both locations.'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(h ? 'बुकिंग विवरण' : 'Booking Details'),
        content: Text(
          '${h ? "यहाँ से" : "From"}: ${from.text}\n'
          '${h ? "यहाँ तक" : "To"}: ${to.text}\n'
          '${h ? "गाड़ी" : "Vehicle"}: $vehicle\n'
          '${h ? "भुगतान" : "Payment"}: $payment\n\n'
          '${h ? "अनुमानित दर" : "Estimated rate"}: '
          '₹${fares[vehicle]}/km\n\n'
          '${h ? "यह डेमो बुकिंग है।" : "This is a demo booking."}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// CARPOOL

class CarpoolPage extends StatefulWidget {
  final bool hindi;

  const CarpoolPage({super.key, required this.hindi});

  @override
  State<CarpoolPage> createState() => _CarpoolPageState();
}

class _CarpoolPageState extends State<CarpoolPage> {
  final from = TextEditingController();
  final to = TextEditingController();
  final price = TextEditingController();

  int seats = 3;
  final List<String> trips = [];

  @override
  void dispose() {
    from.dispose();
    to.dispose();
    price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hindi;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          h ? 'राइड शेयर करें' : 'Share Your Ride',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          h
              ? 'एक ही रास्ते पर जाने वाले यात्रियों के साथ सफर करें।'
              : 'Travel together with people going your way.',
        ),
        const SizedBox(height: 20),
        TextField(
          controller: from,
          decoration: InputDecoration(
            labelText: h ? 'कहाँ से?' : 'From',
            prefixIcon: const Icon(Icons.my_location),
          ),
        ),
        const SizedBox(height: 13),
        TextField(
          controller: to,
          decoration: InputDecoration(
            labelText: h ? 'कहाँ तक?' : 'To',
            prefixIcon: const Icon(Icons.location_on),
          ),
        ),
        const SizedBox(height: 13),
        TextField(
          controller: price,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: h ? 'प्रति सीट किराया ₹' : 'Price per seat ₹',
            prefixIcon: const Icon(Icons.currency_rupee),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          h ? 'खाली सीटें: $seats' : 'Available Seats: $seats',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          value: seats.toDouble(),
          min: 1,
          max: 7,
          divisions: 6,
          activeColor: green,
          label: '$seats',
          onChanged: (v) => setState(() => seats = v.round()),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: green,
            minimumSize: const Size(double.infinity, 52),
          ),
          onPressed: publishTrip,
          icon: const Icon(Icons.add),
          label: Text(h ? 'अपनी यात्रा प्रकाशित करें' : 'Publish Your Trip'),
        ),
        const SizedBox(height: 25),
        Text(
          h ? 'आपकी यात्राएँ' : 'Your Trips',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        if (trips.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Text(
                h ? 'अभी कोई यात्रा नहीं है।' : 'No trips available yet.',
              ),
            ),
          ),
        ...trips.map(
          (trip) => Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.route, color: green),
              title: Text(trip),
              subtitle: Text(h ? 'यात्रा प्रकाशित' : 'Trip published'),
            ),
          ),
        ),
      ],
    );
  }

  void publishTrip() {
    final h = widget.hindi;

    if (from.text.trim().isEmpty ||
        to.text.trim().isEmpty ||
        price.text.trim().isEmpty ||
        double.tryParse(price.text) == null ||
        double.parse(price.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            h ? 'सही यात्रा विवरण भरें।' : 'Enter valid trip details.',
          ),
        ),
      );
      return;
    }

    setState(() {
      trips.add(
        '${from.text} → ${to.text} | ₹${price.text} | $seats seats',
      );
    });

    from.clear();
    to.clear();
    price.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(h ? 'यात्रा प्रकाशित हो गई!' : 'Trip published!'),
      ),
    );
  }
}

// DRIVER DASHBOARD

class DriverPage extends StatefulWidget {
  final bool hindi;

  const DriverPage({super.key, required this.hindi});

  @override
  State<DriverPage> createState() => _DriverPageState();
}

class _DriverPageState extends State<DriverPage> {
  bool online = false;
  int earnings = 0;
  int completed = 0;

  final List<Map<String, dynamic>> requests = [
    {
      'from': 'Mathura Junction',
      'to': 'Vrindavan',
      'fare': 250,
    },
    {
      'from': 'Agra Cantt',
      'to': 'Taj Mahal',
      'fare': 180,
    },
    {
      'from': 'Delhi',
      'to': 'Noida',
      'fare': 450,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final h = widget.hindi;

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          h ? 'ड्राइवर डैशबोर्ड' : 'Driver Dashboard',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: online ? green : Colors.blueGrey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Icon(
                online ? Icons.check_circle : Icons.pause_circle,
                color: Colors.white,
                size: 48,
              ),
              const SizedBox(height: 10),
              Text(
                online
                    ? (h ? 'आप ऑनलाइन हैं' : 'You are Online')
                    : (h ? 'आप ऑफलाइन हैं' : 'You are Offline'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Switch(
                value: online,
                activeThumbColor: Colors.white,
                onChanged: (v) => setState(() => online = v),
              ),
              Text(
                h ? 'राइड प्राप्त करने के लिए ऑनलाइन हों।'
                    : 'Go online to receive rides.',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: statCard(
                h ? 'आज की कमाई' : "Today's Earnings",
                '₹$earnings',
                Icons.currency_rupee,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: statCard(
                h ? 'पूरी राइड' : 'Completed Rides',
                '$completed',
                Icons.check_circle_outline,
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Text(
          h ? 'राइड रिक्वेस्ट' : 'Ride Requests',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        if (!online)
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                h
                    ? 'राइड देखने के लिए पहले ऑनलाइन हों।'
                    : 'Go online to see ride requests.',
              ),
            ),
          ),
        if (online)
          ...requests.map((r) {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹${r['fare']}',
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: green,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('📍 ${r['from']}'),
                    const SizedBox(height: 8),
                    Text('🏁 ${r['to']}'),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => acceptRide(r),
                        child: Text(h ? 'राइड स्वीकार करें' : 'Accept Ride'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget statCard(String title, String value, IconData icon) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Icon(icon, color: green, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  void acceptRide(Map<String, dynamic> ride) {
    final h = widget.hindi;

    setState(() {
      earnings += ride['fare'] as int;
      completed++;
      requests.remove(ride);
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(h ? 'राइड स्वीकार हुई!' : 'Ride Accepted!'),
        content: Text(
          '${ride['from']} → ${ride['to']}\n'
          '${h ? "किराया" : "Fare"}: ₹${ride['fare']}\n\n'
          '${h ? "यह डेमो राइड है।" : "This is a demo ride."}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// PROFILE

class ProfilePage extends StatelessWidget {
  final bool hindi;
  final VoidCallback onLanguage;

  const ProfilePage({
    super.key,
    required this.hindi,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 15),
        const CircleAvatar(
          radius: 48,
          backgroundColor: lightGreen,
          child: Icon(Icons.person, size: 55, color: green),
        ),
        const SizedBox(height: 15),
        Center(
          child: Text(
            hindi ? 'RideMitra उपयोगकर्ता' : 'RideMitra User',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 25),
        Card(
          color: Colors.white,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language, color: green),
                title: Text(hindi ? 'भाषा बदलें' : 'Change Language'),
                subtitle: Text(hindi ? 'हिंदी' : 'English'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: onLanguage,
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.payment, color: green),
                title: Text(hindi ? 'भुगतान विकल्प' : 'Payment Options'),
                subtitle: const Text('UPI / Cash'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.history, color: green),
                title: Text(hindi ? 'राइड हिस्ट्री' : 'Ride History'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.support_agent, color: green),
                title: Text(hindi ? 'सहायता' : 'Help & Support'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(hindi ? 'सहायता' : 'Help'),
                      content: Text(
                        hindi
                            ? 'RideMitra सहायता सुविधा जल्द उपलब्ध होगी।'
                            : 'RideMitra support will be available soon.',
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
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.info_outline, color: green),
                title: const Text('RideMitra 2.0'),
                subtitle: Text(hindi ? 'प्रारंभिक संस्करण' : 'Prototype Version'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
