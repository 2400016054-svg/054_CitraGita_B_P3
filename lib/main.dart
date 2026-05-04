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
      home: const PetPage(),
    );
  }
}

class PetPage extends StatelessWidget {
  const PetPage({super.key});

  final List<Map<String, dynamic>> pets = const [
    {
      "name": "Kucing 🐱",
      "desc": "Hewan rumahan yang manja dan menggemaskan.",
      "icon": Icons.pets
    },
    {
      "name": "Anjing 🐶",
      "desc": "Setia, aktif, dan dekat dengan manusia.",
      "icon": Icons.pets
    },
    {
      "name": "Kelinci 🐰",
      "desc": "Imut dan suka makan sayuran.",
      "icon": Icons.cruelty_free
    },
    {
      "name": "Hamster 🐹",
      "desc": "Kecil, lucu, dan aktif berlari.",
      "icon": Icons.circle
    },
    {
      "name": "Burung 🐦",
      "desc": "Memiliki suara merdu dan warna indah.",
      "icon": Icons.flutter_dash
    },
    {
      "name": "Ikan 🐠",
      "desc": "Cocok untuk akuarium dan menenangkan.",
      "icon": Icons.water
    },
    {
      "name": "Gecko 🦎",
      "desc": "Reptil kecil yang tenang dan unik.",
      "icon": Icons.bug_report
    },
    {
      "name": "Ular 🐍",
      "desc": "Eksotis dan menarik bagi pecinta reptil.",
      "icon": Icons.timeline
    },
    {
      "name": "Laba-laba 🕷️",
      "desc": "Unik dan biasa dipelihara dalam wadah khusus.",
      "icon": Icons.bug_report
    },
    {
      "name": "Kalajengking 🦂",
      "desc": "Hewan eksotis dengan tampilan kuat.",
      "icon": Icons.warning
    },
    {
      "name": "Buaya 🐊",
      "desc": "Reptil besar yang hidup di air dan darat, dikenal sebagai predator kuat.",
      "icon": Icons.landscape
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text("Hewan yang Biasa Dipelihara 🐾"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView.builder(
        itemCount: pets.length,
        itemBuilder: (context, index) {
          final pet = pets[index];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 5)
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 🐾 Avatar
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.orange[100],
                  child: Icon(
                    pet["icon"],
                    color: Colors.orange,
                  ),
                ),

                const SizedBox(width: 12),

                // 📝 Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pet["name"],
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        pet["desc"],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                const Icon(Icons.favorite, color: Colors.pink),
              ],
            ),
          );
        },
      ),
    );
  }
}