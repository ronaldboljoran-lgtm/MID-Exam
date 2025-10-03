import 'package:flutter/material.dart';

void main() {
  runApp(const GRCApp());
}

class GRCApp extends StatelessWidget {
  const GRCApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GRCLogoPage(),
    );
  }
}

class GRCLogoPage extends StatelessWidget {
  const GRCLogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // HEADER with White Background + Logo
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
            color: Colors.white,
            child: Center(
              child: Image.network(
                "https://media.licdn.com/dms/image/C560BAQFFiR2IYmFM8A/company-logo_200_200/0/1607082150098?e=2147483647&v=beta&t=qt02ltiO6tRAyCWqWB0eQcK1sC186hOtRqNLw4rrPE0",
                height: 100,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // COLLEGES SECTION
          Expanded(
            child: GridView.count(
              crossAxisCount: 2, // 2 items per row
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              padding: const EdgeInsets.all(16),
              children: const [
                CollegeCard(title: "COA", subtitle: "College of Accountancy"),
                CollegeCard(title: "CCS", subtitle: "College of Computer Studies"),
                CollegeCard(title: "EDUC", subtitle: "College of Education"),
                CollegeCard(
                    title: "CBAE",
                    subtitle:
                    "College of Business Administration & Entrepreneurship"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CollegeCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const CollegeCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigate to detail page when clicked
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CollegeDetailPage(title: title, subtitle: subtitle),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        elevation: 4,
        color: Colors.red.shade700,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CollegeDetailPage extends StatelessWidget {
  final String title;
  final String subtitle;

  const CollegeDetailPage({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.red.shade700,
      ),
      body: Center(
        child: Text(
          subtitle,
          style: const TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

