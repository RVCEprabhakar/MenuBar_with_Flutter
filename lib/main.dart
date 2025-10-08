import 'package:flutter/material.dart';
// ✅ Import your profile page file here:
import 'ProfilePage.dart'; // <-- make sure this matches your actual file name
import 'SettingPage.dart';
void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Home(),
  routes: {
    '/profile': (context) => const ProfilePage(),
    '/setting': (context) => const SettingPage(),
  },
));

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[600],
// menu icon is showing here
        leading: PopupMenuButton<String>(
          icon: const Icon(Icons.menu),
          onSelected: (value) {
            if (value == 'profile') {
              Navigator.pushNamed(context, '/profile');
            }
            if (value == 'setting') {
              Navigator.pushNamed(context, '/setting');
            }
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Menu'),
                content: Text('$value clicked!'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
            );


          },
          itemBuilder: (BuildContext context) => <PopupMenuItem<String>>[
             PopupMenuItem<String>(
              value: 'profile',
              child: Text('Profile'),
            ),
            PopupMenuItem<String>(
              value: 'setting',
              child: Text('Setting'),
            ),
             PopupMenuItem<String>(
              value: 'logout',
              child: Text('Logout'),
            ),
            PopupMenuItem<String>(
              value: 'about',
              child: Text('About'),
            ),
            PopupMenuItem<String>(
              value: 'help',
              child: Text('Help'),
            ),
            PopupMenuItem<String>(
              value: 'contact',
              child: Text('Contact'),
            ),
            PopupMenuItem<String>(
              value: 'share',
              child: Text('Share'),
            ),
            PopupMenuItem<String>(
              value: 'rate',
              child: Text('Rate'),
            ),
            PopupMenuItem<String>(
              value: 'feedback',
              child: Text('Feedback'),
            ),
            PopupMenuItem<String>(
              value: 'privacy',
              child: Text('Privacy'),
            ),
            PopupMenuItem<String>(
              value: 'terms',
              child: Text('Terms'),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AlertDialog(
                  title: Text('Search'),
                  content: Text('Search icon clicked!'),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AlertDialog(
                  title: Text('Notifications'),
                  content: Text('Notifications icon clicked!'),
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.blue[600],
      body: const Center(
        child: Text("This is the home page body."),
      ),
    );
  }
}

