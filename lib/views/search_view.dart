import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';

// List of country data
final List<Map<String, String>> towns = [
  {'name': 'Washington', 'flag': 'assets/images/washington_dc.png'},
  {'name': 'London', 'flag': 'assets/images/london_england.png'},
  {'name': 'Montreal', 'flag': 'assets/images/montreal_canada.png'},
  {'name': 'New delhi', 'flag': 'assets/images/new_delhi_india.png'},
  {'name': 'Accra', 'flag': 'assets/images/accra_ghana.png'},
  {
    'name': 'Johannesburg',
    'flag': 'assets/images/johannesburg_southafrica.png'
  },
  {'name': 'Cairo', 'flag': 'assets/images/cairo_egypt.png'},
  {'name': 'Berlin', 'flag': 'assets/images/berlin_germany.png'},
  {'name': 'Dar es Salaam', 'flag': 'assets/images/dar_es_salaam_tanzania.png'},
  {'name': 'Rabat', 'flag': 'assets/images/rabat_morocco.png'},
  {'name': 'Vienna', 'flag': 'assets/images/vienna_austria.png'},
  {'name': 'Rio de Janeiro', 'flag': 'assets/images/rio_de_janeiro_brazil.png'},
  {'name': 'Brussels', 'flag': 'assets/images/brussels_belgium.png'},
  {'name': 'Beijing', 'flag': 'assets/images/beijing_china.png'},
  {'name': 'Paris', 'flag': 'assets/images/paris_france.png'},
];

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Color.fromARGB(255, 73, 129, 162),
        title: Text(
          'Search a City',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            fontFamily: GoogleFonts.aladin().fontFamily,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 66, 132, 162),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Carousel
            CarouselSlider.builder(
              itemCount: towns.length,
              itemBuilder: (context, index, realIndex) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.lightBlue,
                        Colors.white,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 1,
                        color: Colors.lightBlue.withOpacity(0.2),
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Circular image
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black54,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              towns[index]['flag']!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.location_city);
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // City name
                        Text(
                          towns[index]['name']!,
                          style: TextStyle(
                            fontFamily: GoogleFonts.aladin().fontFamily,
                            fontSize: 24,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                height: 200,
                viewportFraction: 0.30,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 1),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayCurve: Curves.linear,
                enableInfiniteScroll: true,
                pageSnapping: false,
                disableCenter: true,
              ),
            ),

            const SizedBox(height: 50),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.85),
                      Colors.white.withOpacity(0.65),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.lightBlue,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.lightBlue.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: TextField(
                  onSubmitted: (value) async {
                    var getWeatherCubit =
                        BlocProvider.of<GetWeatherCubit>(context);
                    getWeatherCubit.getWeather(cityName: value);
                    Navigator.pop(context);
                  },
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 18,
                      horizontal: 20,
                    ),
                    border: InputBorder.none,
                    hintText: 'Enter City Name',
                    labelText: 'Search',
                    floatingLabelStyle: TextStyle(
                        color: Colors.lightBlue,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                    hintStyle: TextStyle(
                      fontFamily: GoogleFonts.aladin().fontFamily,
                      fontSize: 20,
                      color: Colors.black54,
                    ),
                    suffixIcon: const Icon(
                      Icons.search,
                      size: 28,
                      color: Colors.lightBlue,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
