import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {

  final Function(String) onFavorite;
  final List<String> favorites;

  const HomePage({
    super.key,
    required this.onFavorite,
    required this.favorites,
  });

  final List<String> photos = const [
    "assets/fashion.jpg",
    "assets/go.jpg",
    "assets/KEONHO.jpg",
    "assets/lngshot.jpg",
    "assets/lullby.jpg",
    "assets/mention.jpg",
    "assets/what you want.jpg",
    "assets/ykk.jpg",
  ];

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        const SizedBox(height: 20),

        /// TITLE
        const Text(
          "Arcieve",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFFFF8FAB),
          ),
        ),

        const SizedBox(height: 15),

        /// SEARCH BAR
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.withOpacity(0.15),
                  blurRadius: 10,
                )
              ],
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.pink),
                hintText: "Search aesthetic...",
                border: InputBorder.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),

        /// MASONRY GRID
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: MasonryGridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              itemCount: photos.length,

              itemBuilder: (context, index){

                final img = photos[index];
                final isFav = favorites.contains(img);

                return GestureDetector(
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(image: img),
                      ),
                    );
                  },
                  child: Stack(
                    children: [

                      Hero(
                        tag: img,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            img,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: ()=>onFavorite(img),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isFav
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: const Color(0xFFFF8FAB),
                              size: 20,
                            ),
                          ),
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
    );
  }
}