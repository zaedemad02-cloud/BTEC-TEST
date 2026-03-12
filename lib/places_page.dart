import 'package:flutter/material.dart';
import 'place_details_page.dart';

class PlacesPage extends StatelessWidget {
  const PlacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("المعالم السياحية"),
        backgroundColor: const Color.fromARGB(255, 243, 147, 3),
      ),
      body: ListView(
        children: [
          buildPlace(context, "البتراء", "assets/petra.webp"),
          buildPlace(context, "جرش", "assets/jerash.webp"),
          buildPlace(context, "العقبة", "assets/aqaba.webp"),
          buildPlace(context, "مادبا", "assets/madaba.webp"),
          buildPlace(context, "دير علا", "assets/deir.webp"),
        ],
      ),
    );
  }

  Widget buildPlace(BuildContext context, String name, String image) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.place, 
          color: Color.fromARGB(255, 122, 224, 241),
        ),
        title: Text(
          name, 
          style: const TextStyle(fontSize: 18),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        
        // ✅ هنا التعديل المهم - زر واحد فقط
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlaceDetailsPage(
                title: name, 
                imagePath: image,
              ),
            ),
          );
        },
      ),
    );
  }
}