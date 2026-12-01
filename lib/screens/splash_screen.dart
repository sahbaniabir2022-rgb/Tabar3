
import 'package:flutter/material.dart';
import 'accueil_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const Color rouge = Color(0xFFD00000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFF0F3),
              Colors.white,
              Color(0xFFFFE4E8),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: 55,
                left: 35,
                child: _heart(Colors.pink.shade100, 30),
              ),
              Positioned(
                top: 110,
                right: 40,
                child: _heart(Colors.pink.shade100, 35),
              ),
              Positioned(
                top: 190,
                left: 20,
                child: _heart(Colors.pink.shade200, 18),
              ),
              Positioned(
                top: 250,
                right: 25,
                child: _heart(Colors.pink.shade100, 20),
              ),

              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),

                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.volunteer_activism,
                            size: 145,
                            color: Colors.pink.shade200,
                          ),
                          const Positioned(
                            top: 0,
                            child: Icon(
                              Icons.water_drop,
                              color: rouge,
                              size: 125,
                            ),
                          ),
                          const Positioned(
                            top: 48,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Tabar3',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: rouge,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Donner son sang,\nc’est sauver des vies',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 35),

                      SizedBox(
                        width: 190,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AccueilScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: rouge,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Commencer',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 35,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFC4CE),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(100),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heart(Color color, double size) {
    return Icon(
      Icons.favorite,
      color: color,
      size: size,
    );
  }
}
