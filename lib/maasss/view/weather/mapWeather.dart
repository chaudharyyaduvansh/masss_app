import 'package:flutter/material.dart';

class KabulWeatherScreen extends StatelessWidget {
  const KabulWeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // App Bar //
              Row(
                children: [
                  const Icon(Icons.arrow_back, size: 30),
                  const SizedBox(width: 15),
                  const Text(
                    "Kabul",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // ------------------ MAP CARD ------------------
              Container(
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Colors.black,
                    )
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  "assets/miscellaneous/Weather/mapWeather/weather_mapbg.png",    // replace with your map image
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),

              // ------------------ WEATHER SUMMARY CARD ------------------
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Colors.black.withOpacity(0.05),
                    )
                  ],
                ),

                child: Row(
                  children: [
                    // Left side
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Afghanistan",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600)),
                          SizedBox(height: 8),
                          Text("↑ 38°C   ↓ 18°C",
                              style: TextStyle(fontSize: 15)),
                        ],
                      ),
                    ),

                    Container(
                      height: 70,
                      width: 1,
                      color: Colors.grey.shade300,
                    ),

                    // Right side
                    Expanded(
                      child: Column(
                        children: const [
                          Text("13 Aug 2020",
                              style: TextStyle(
                                fontSize: 15,
                              )),
                          SizedBox(height: 6),
                          Text("Thu, 1.59 PM", style: TextStyle(fontSize: 13)),
                          SizedBox(height: 10),
                          Icon(Icons.wb_sunny, color: Colors.orange, size: 38),
                          Text("28°C",
                              style: TextStyle(
                                  fontSize: 32, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text("Rain starting in the afternoon",
                              style: TextStyle(
                                  color: Colors.blue, fontSize: 14)),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------ SUNRISE & SUNSET CARD ------------------
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Colors.black.withOpacity(0.05),
                    )
                  ],
                ),

                child: Row(
                  children: [
                    // Sunrise
                    Expanded(
                      child: Column(
                        children: const [
                          Icon(Icons.wb_sunny, size: 32, color: Colors.orange),
                          SizedBox(height: 4),
                          Text("Sunrise",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text("3.13 AM", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),

                    Container(
                      height: 40,
                      width: 1,
                      color: Colors.grey.shade300,
                    ),

                    // Sunset
                    Expanded(
                      child: Column(
                        children: const [
                          Icon(Icons.wb_twilight, size: 32, color: Colors.orange),
                          SizedBox(height: 4),
                          Text("Sunset",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text("3.51 PM", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------ INFO CARDS ------------------
              buildInfoCard(Icons.visibility, "Visibility", "9 Km"),
              buildInfoCard(Icons.water_drop, "Humidity", "79%"),
              buildInfoCard(Icons.speed, "Pressure", "000 Hpa"),
              buildInfoCard(Icons.cloud, "Winds Speed", "000 km/h"),
            ],
          ),
        ),
      ),
    );
  }

  //  REUSABLE CARD FUNCTION --------------
  Widget buildInfoCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black.withOpacity(0.05),
          )
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.blue.shade600,
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                )),
          ),
          Text(value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              )),
        ],
      ),
    );
  }
}
