import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class OffrePage extends StatelessWidget {
  const OffrePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imageList = [
      'assets/offre1.png', 
      'assets/images1.jpeg',
      'assets/offer3.jpeg',
      'assets/offer4.jpeg',
    ];

    final List<String> offerTitles = [
      'Halloween - 50% OFF',
      'Winter Collection - Buy 1 Get 1 Free',
      'New Arrivals - Limited Time Deal',
      'Flash Sale - Up to 70% OFF',
    ];

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 200.0,
          autoPlay: true, // Enable auto-sliding
          autoPlayInterval: Duration(seconds: 3), // Slide every 3 seconds
          autoPlayAnimationDuration: Duration(milliseconds: 800),
          autoPlayCurve: Curves.fastOutSlowIn,
          pauseAutoPlayOnTouch: true, // Pause when user touches
          enlargeCenterPage: true, // Make center item larger
          enlargeFactor: 0.2, // Make center card 20% larger
          viewportFraction: 0.7, // Reduced from 0.9 to show side cards
          enableInfiniteScroll: true, // Infinite looping
        ),
        items: imageList.asMap().entries.map((entry) {
          int index = entry.key;
          String imagePath = entry.value;
          
          return Builder(
            builder: (BuildContext context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[200],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Actual image with error handling
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback if image doesn't load
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.purple.withOpacity(0.3),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.local_offer,
                                    size: 50,
                                    color: Colors.purple,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    offerTitles[index],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    'Slide ${index + 1}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                    // Gradient overlay for better text readability
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    
                    // Offer title
                    Positioned(
                      bottom: 15,
                      left: 15,
                      right: 15,
                      child: Text(
                        offerTitles[index],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    
                    // Slide indicator
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${index + 1}/${imageList.length}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}