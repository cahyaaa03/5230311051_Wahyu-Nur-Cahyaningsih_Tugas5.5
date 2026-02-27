import 'dart:ui';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String image;
  const DetailPage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      body: Center(
        child: Container(
          width: 360,
          height: 720,
          margin: const EdgeInsets.symmetric(vertical: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 35,
                spreadRadius: 6,
              )
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Scaffold(
              backgroundColor: Colors.black,

              body: Stack(
                children: [

                  /// background blur halus
                  Positioned.fill(
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),

                  BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                    child: Container(
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ),

                  SafeArea(
                    child: Column(
                      children: [

                        /// back
                        Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back_ios,
                                color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),

                        const Spacer(),

                        /// FOTO UTAMA (FOKUS CANTIK)
                        Hero(
                          tag: image,
                          child: Container(
                            width: 270,
                            height: 420,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              image: DecorationImage(
                                image: AssetImage(image),
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.7),
                                  blurRadius: 40,
                                )
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        /// indikator kecil aesthetic
                        Container(
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}