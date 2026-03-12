import 'package:flutter/material.dart';

class PlaceDetailsPage extends StatelessWidget {
  final String title;
  final String imagePath;

  const PlaceDetailsPage({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color.fromARGB(255, 243, 139, 2),
      ),
      body: Column(
        children: [
          Image.asset(
            imagePath,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "$title من أجمل المعالم السياحية في الأردن ويتميز بجماله التاريخي والطبيعي.",
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}