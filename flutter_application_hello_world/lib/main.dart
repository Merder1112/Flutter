import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลนักศึกษา'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // รูปโปรไฟล์
            CircleAvatar(
              radius: 70,
              backgroundImage: const AssetImage('assets/images/ohm.jpg'),
            ),

            const SizedBox(height: 16),

            // ชื่อ
            const Text(
              'นายจิรกิตติ์ โลหะวาทิน',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Card ข้อมูล
            buildInfoCard(
              icon: Icons.badge,
              title: 'รหัสนักศึกษา',
              value: '663450173-3',
            ),
            buildInfoCard(
              icon: Icons.computer,
              title: 'หลักสูตร',
              value: 'วิทยาการคอมพิวเตอร์เอกสารสนเทศ',
            ),
            buildInfoCard(
              icon: Icons.school,
              title: 'มหาวิทยาลัย',
              value: 'มหาวิทยาลัยขอนแก่น วิทยาเขตหนองคาย',
            ),

            const SizedBox(height: 30),

            const Text(
              'Social Media',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // ปุ่ม Social
            buildSocialButton(
              icon: Icons.code,
              label: 'GitHub',
              color: Colors.black,
              onTap: () =>
                  _openLink('https://github.com/Merder1112'),
            ),
            buildSocialButton(
              icon: Icons.facebook,
              label: 'Facebook',
              color: Colors.blue,
              onTap: () =>
                  _openLink('https://www.facebook.com/xom.khrab.bbb/'),
            ),
            buildSocialButton(
              icon: Icons.camera_alt,
              label: 'Instagram',
              color: Colors.pink,
              onTap: () =>
                  _openLink('https://www.instagram.com/ohm_khrabbbb/'),
            ),
          ],
        ),
      ),
    );
  }

  // Card แสดงข้อมูล
  Widget buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  // ปุ่ม Social Media
  Widget buildSocialButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 45),
        ),
      ),
    );
  }
}
