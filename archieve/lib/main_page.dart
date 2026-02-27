import 'package:flutter/material.dart';
import 'home_page.dart';
import 'favorite_page.dart';
import 'category_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int index = 0;
  List<String> favorites = [];

  @override
  Widget build(BuildContext context) {

    final pages = [
      HomePage(
        favorites: favorites,
        onFavorite: (img){
          setState(() {
            if(favorites.contains(img)){
              favorites.remove(img);
            }else{
              favorites.add(img);
            }
          });
        },
      ),
      const CategoryPage(),
      FavoritePage(favorites: favorites),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      body: Center(
        child: Container(
          width: 360,
          height: 720,
          margin: const EdgeInsets.symmetric(vertical: 30),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8FB),
            borderRadius: BorderRadius.circular(40),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 35,
                spreadRadius: 5,
              )
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Scaffold(
              backgroundColor: const Color(0xFFFFF8FB),
              body: pages[index],

              floatingActionButton: FloatingActionButton(
                backgroundColor: const Color(0xFFFF8FAB),
                onPressed: () {},
                child: const Icon(Icons.add),
              ),

              bottomNavigationBar: BottomNavigationBar(
                currentIndex: index,
                onTap: (i)=>setState(()=>index=i),
                selectedItemColor: const Color(0xFFFF8FAB),
                unselectedItemColor: Colors.grey,
                backgroundColor: Colors.white,
                elevation: 10,
                items: const [
                  BottomNavigationBarItem(
                      icon: Icon(Icons.home), label: "Home"),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.grid_view), label: "Category"),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.favorite), label: "Favorite"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}