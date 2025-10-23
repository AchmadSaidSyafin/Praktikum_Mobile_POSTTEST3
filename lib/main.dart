import 'package:flutter/material.dart';
import 'package:pendakiangunung/listgunung.dart';
import 'register.dart';
import 'login.dart';

void main() {
  runApp(MountApp());
}

class MountApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Arial'),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const SignInPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => MainScreen(),
      },
    );
  }
}

// === MainScreen: Bottom Navigation ===
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    MountainScreen(),
    Center(child: Text("Checklist dalam pengembangan")),
    Center(child: Text("Cuaca dalam pengembangan")),
    Center(child: Text("Profil dalam pengembangan")),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.terrain), label: "Gunung"),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: "Checklist"),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: "Cuaca"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}

// === HomeScreen ===
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> quickActions = [
    {"icon": Icons.cloud, "title": "Cek Cuaca", "subtitle": "Prakiraan cuaca terkini", "color": Color(0xFFE0F2FE)},
    {"icon": Icons.phone, "title": "Kontak Darurat", "subtitle": "Nomor penting & SAR", "color": Color(0xFFFCE7F3)},
    {"icon": Icons.map, "title": "Rute & Navigasi", "subtitle": "Peta dan jalur pendakian", "color": Color(0xFFEFFDF4)},
    {"icon": Icons.group, "title": "Komunitas", "subtitle": "Bergabung dengan pendaki", "color": Color(0xFFEDE9FE)},
  ];

  final List<Map<String, dynamic>> popularMountains = [
    {
      "name": "Gunung Bromo",
      "location": "Jawa Timur",
      "rating": 4.8,
      "difficulty": "Mudah",
      "height": "2,329m",
      "days": "1-2 hari",
      "desc": "Nikmati sunrise terbaik di kawah Bromo",
      "image": "assets/images/gbromo.jpg",
    },
    {
      "name": "Gunung Semeru",
      "location": "Jawa Timur",
      "rating": 4.9,
      "difficulty": "Sulit",
      "height": "3,676m",
      "days": "3-4 hari",
      "desc": "Mahameru, puncak tertinggi Pulau Jawa",
      "image": "assets/images/gsemeru.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === Header ===
            Stack(
              children: [
                Image.asset(
                  "assets/images/beranda.jpg",
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 280,
                  color: Colors.black.withOpacity(0.4),
                ),
                Positioned(
                  top: 40,
                  left: 16,
                  right: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white30,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text("Selamat Datang KING!", style: TextStyle(color: Colors.white)),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Jelajahi Puncak",
                        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w500),
                      ),
                      GradientText(
                        'INDONESIA',
                        gradient: LinearGradient(colors: [Colors.greenAccent, Colors.lightBlueAccent]),
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Panduan lengkap pendakian gunung terbaik Indonesia",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white38,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        onPressed: () {},
                        child: Text("Mulai Petualangan"),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // === Statistik ===
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat(Icons.terrain, "120+", "Gunung Terdaftar"),
                  _buildStat(Icons.person, "15K+", "Pendaki Aktif"),
                  _buildStat(Icons.calendar_today, "50+", "Trip Tersedia"),
                ],
              ),
            ),

            // === Aksi Cepat ===
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Aksi Cepat", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Icon(Icons.trending_up, color: Colors.green, size: 18),
                ],
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.all(16),
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.9,
              ),
              itemCount: quickActions.length,
              itemBuilder: (context, index) {
                var action = quickActions[index];
                return Container(
                  decoration: BoxDecoration(
                    color: action["color"],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(action["icon"], size: 30, color: Colors.black54),
                      Spacer(),
                      Text(action["title"], style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text(action["subtitle"], style: TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                );
              },
            ),

            // === Gunung Populer ===
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Gunung Populer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MountainScreen()));
                    },
                    child: Text("Lihat Semua", style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(IconData icon, String number, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        SizedBox(height: 4),
        Text(number, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.black54, fontSize: 12)),
      ],
    );
  }
}

// === Gradient Text Widget ===
class GradientText extends StatelessWidget {
  const GradientText(this.text, {required this.gradient, this.style});

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          gradient.createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child:
      Text(text, style: (style ?? const TextStyle()).copyWith(color: Colors.white)),
    );
  }
}
