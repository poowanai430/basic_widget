import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout Practice',
      home: const ProfilePracticeScreen(),
    );
  }
}

class ProfilePracticeScreen extends StatelessWidget {
  const ProfilePracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const double mainSpacing = 20;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Layout Practice',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(mainSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Row 1: ส่วนโปรไฟล์ (รูปโปรไฟล์ + ชื่อ + คำบรรยาย)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.indigoAccent,
                  backgroundImage: AssetImage('assets/Image.jfif'),
                ),
                const SizedBox(width: mainSpacing),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Poowanai kooyjud',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Flutter Learner',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: mainSpacing),

            // Row 2: การ์ดข้อมูล 2 ใบ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard(
                  icon: Icons.bookmark_border,
                  iconColor: Colors.indigoAccent,
                  count: '5',
                  label: 'Courses',
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  icon: Icons.star,
                  iconColor: Colors.amber,
                  count: '12',
                  label: 'Completed',
                ),
              ],
            ),

            const SizedBox(height: mainSpacing),

            // Row 3: ปุ่ม 2 ปุ่ม
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 150,
                  height: 50,
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow, color: Colors.white),
                    label: const Text(
                      'Start',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 150,
                  height: 50,
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.bar_chart, color: Colors.white),
                    label: const Text(
                      'Progress',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String count,
    required String label,
  }) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: iconColor),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
