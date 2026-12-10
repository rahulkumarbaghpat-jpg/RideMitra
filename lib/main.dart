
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
        fontFamily: 'Roboto',
        colorSchemeSeed: const Color(0xFF00A878),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFDCF8EC),
                    child: Icon(Icons.directions_car,
                        color: Color(0xFF009B70), size: 30),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('RideMitra',
                            style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF087F62))),
                        Text('Your Ride, Your Way',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none,
                        color: Colors.black87, size: 29),
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE9E2FF),
                    child: Icon(Icons.person, color: Colors.deepPurple),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF00A878),
                      Color(0xFF087CCB),
                      Color(0xFF6852D6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Namaste! 👋',
                        style: TextStyle(
                            color: Colors.white70, fontSize: 17)),
                    SizedBox(height: 8),
                    Text('Where are you going?',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Your journey starts with RideMitra.',
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text('Book Your Ride',
                  style: TextStyle(
                      fontSize: 21, fontWeight: FontWeight.bold)),

              const SizedBox(height: 15),

              Row(
                children: [
                  rideOption(Icons.two_wheeler, 'Bike',
                      const Color(0xFFFFE6C7)),
                  rideOption(Icons.electric_rickshaw, 'Auto',
                      const Color(0xFFDDF5FF)),
                  rideOption(Icons.local_taxi, 'Mini',
                      const Color(0xFFE8E0FF)),
                  rideOption(Icons.directions_car, 'Sedan',
                      const Color(0xFFFFE0E8)),
                ],
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.my_location,
                            color: Color(0xFF00A878)),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text('Current Location',
                              style: TextStyle(fontSize: 15)),
                        ),
                      ],
                    ),
                    const Divider(height: 25),
                    const Row(
                      children: [
                        Icon(Icons.location_on,
                            color: Colors.deepOrange),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text('Where to?',
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text('Explore More',
                  style: TextStyle(
                      fontSize: 21, fontWeight: FontWeight.bold)),

              const SizedBox(height: 15),

              Row(
                children: [
                  extraOption(Icons.map, 'Outstation',
                      const Color(0xFFE0F3FF)),
                  const SizedBox(width: 12),
                  extraOption(Icons.people, 'Carpool',
                      const Color(0xFFF0E6FF)),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF9B43), Color(0xFFFF5D68)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ride More, Save More!',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text('Discover exciting ride offers.',
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    Icon(Icons.local_offer,
                        color: Colors.white, size: 45),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              const Center(
                child: Text('Made with ❤️ by RideMitra',
                    style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF009B70),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long), label: 'My Rides'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget rideOption(IconData icon, String name, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 7),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: Colors.black87),
            const SizedBox(height: 8),
            Text(name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget extraOption(IconData icon, String name, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, size: 35),
            const SizedBox(height: 8),
            Text(name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
