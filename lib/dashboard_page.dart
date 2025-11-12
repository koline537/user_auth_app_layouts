import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with SingleTickerProviderStateMixin {
  final int totalUsers = 20;
  final int activeUsers = 15;
  final int newUsers = 5;
  final int inactiveUsers = 5;

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1200));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedCard(String title, String subtitle, double percentage, int index, IconData icon) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(begin: Offset(0, 0.5), end: Offset.zero),
      duration: Duration(milliseconds: 500 + index * 200),
      curve: Curves.easeOut,
      builder: (context, offset, child) {
        return Transform.translate(
          offset: offset * 100,
          child: child,
        );
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {},
          child: AnimatedContainer(
            duration: Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF9B30FF), Color(0xFF6A0DAD)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: Colors.white, size: 30),
                    SizedBox(width: 10),
                    Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
                SizedBox(height: 5),
                Text(subtitle, style: TextStyle(color: Colors.white70)),
                SizedBox(height: 10),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: percentage),
                  duration: Duration(seconds: 1),
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    color: Colors.white,
                    backgroundColor: Colors.white24,
                    minHeight: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF6A0DAD)),
        title: Text(title),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        backgroundColor: Color(0xFF6A0DAD),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF6A0DAD)),
              child: Text('Navigation', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            _buildDrawerItem(Icons.home, 'Home', () {}),
            _buildDrawerItem(Icons.person, 'Profile', () {}),
            _buildDrawerItem(Icons.settings, 'Settings', () {}),
            _buildDrawerItem(Icons.logout, 'Logout', () {
              Navigator.pushNamed(context, '/');
            }),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome animation
            TweenAnimationBuilder<Offset>(
              tween: Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero),
              duration: Duration(milliseconds: 800),
              curve: Curves.easeOut,
              builder: (context, offset, child) {
                return Transform.translate(offset: Offset(offset.dx * 200, 0), child: child);
              },
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFF9B30FF),
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  SizedBox(width: 15),
                  Text('Hi, Mizzy!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(height: 30),
         
            _buildAnimatedCard('Total Users', '$totalUsers users', 1.0, 0, Icons.group),
            _buildAnimatedCard('Active Users', '$activeUsers users', activeUsers / totalUsers, 1, Icons.check_circle),
            _buildAnimatedCard('New Users', '$newUsers users', newUsers / totalUsers, 2, Icons.person_add),
            _buildAnimatedCard('Inactive Users', '$inactiveUsers users', inactiveUsers / totalUsers, 3, Icons.remove_circle),
          ],
        ),
      ),
    );
  }
}
