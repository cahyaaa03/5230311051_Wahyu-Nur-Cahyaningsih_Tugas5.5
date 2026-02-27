import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {

    final categories = [
      {"title": "Fashion", "icon": Icons.checkroom},
      {"title": "Boyband", "icon": Icons.music_note},
      {"title": "Aesthetic", "icon": Icons.auto_awesome},
      {"title": "Soft Girl", "icon": Icons.favorite},
      {"title": "Korean", "icon": Icons.star},
      {"title": "Pinterest", "icon": Icons.photo},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),

      body: Column(
        children: [

          const SizedBox(height: 25),

          const Text(
            "Categories",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFF8FAB),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1,
                ),

                itemBuilder: (context, index) {

                  final cat = categories[index];

                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.pink.shade100,
                          Colors.pink.shade50
                        ],
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.25),
                          blurRadius: 15,
                        )
                      ],
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Icon(cat["icon"] as IconData,
                            size: 40,
                            color: Colors.pink),

                        const SizedBox(height: 10),

                        Text(
                          cat["title"].toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}