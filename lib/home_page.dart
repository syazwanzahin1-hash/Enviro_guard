import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard.dart';
import 'integrity_page.dart';
import 'login_page.dart';
import 'video_page.dart'; // IMPORT FAIL VIDEO BARU

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Main Menu', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (!mounted) return;
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
              },
              icon: Icon(Icons.logout, color: Colors.white)
          )
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),

              Image.network(
                'https://media4.giphy.com/media/v1.Y2lkPTZjMDliOTUyZmF3M3N0cXMzc3Y1MzB1dGsxdDJ6N2V4eGpiMXAzMXVwYnJidXVucyZlcD12MV9naWZzX3NlYXJjaCZjdD1n/l1KVcrdl7rJpFnY2s/giphy.gif',
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 30),

              Text(
                'ENVIRO GUARD',
                style: GoogleFonts.saira(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[800],
                    letterSpacing: 2.0
                ),
              ),

              SizedBox(height: 50),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardPage()));
                },
                icon: Icon(Icons.dashboard, color: Colors.white),
                label: Text('Smart Dashboard', style: TextStyle(color: Colors.white, fontSize: 18)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, fixedSize: Size(300, 60)),
              ),

              SizedBox(height: 20),


              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => VideoPage()));
                },
                icon: Icon(Icons.play_circle_fill, color: Colors.white),
                label: Text('Video', style: TextStyle(color: Colors.white, fontSize: 18)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal[600], fixedSize: Size(300, 60)),
              ),

              SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => IntegrityPage()));
                },
                icon: Icon(Icons.verified_user, color: Colors.white),
                label: Text('Academic Integrity', style: TextStyle(color: Colors.white, fontSize: 18)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal[800], fixedSize: Size(300, 60)),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}