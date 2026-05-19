// Import Flutter Material Package
import 'package:flutter/material.dart';

// Main Function
void main() {
  runApp(MyApp());
}

// Main Application Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Remove Debug Banner
      debugShowCheckedModeBanner: false,

      // App Title
      title: 'Image Gallery',

      // Theme
      theme: ThemeData(primarySwatch: Colors.blue),

      // Home Screen
      home: GalleryScreen(),
    );
  }
}

// Gallery Screen
class GalleryScreen extends StatelessWidget {
  // Constructor
  GalleryScreen({super.key});

  // Gallery Items List
  final List<Map<String, String>> galleryItems = [
    {
      'image': 'assets/images/image1.jpg',
      'title': 'Mountain',
      'date': '2025',
      'description': 'Beautiful mountain view',
    },
    {
      'image': 'assets/images/image2.jpg',
      'title': 'Beach',
      'date': '2025',
      'description': 'Relaxing beach sunset',
    },
    {
      'image': 'assets/images/image3.jpg',
      'title': 'Forest',
      'date': '2025',
      'description': 'Green forest nature',
    },
    {
      'image': 'assets/images/image4.jpg',
      'title': 'City',
      'date': '2025',
      'description': 'Modern city lights',
    },
    {
      'image': 'assets/images/image5.jpg',
      'title': 'River',
      'date': '2025',
      'description': 'Peaceful river landscape',
    },
    {
      'image': 'assets/images/image6.jpg',
      'title': 'Flowers',
      'date': '2025',
      'description': 'Colorful flowers',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(title: Text('Image Gallery'), centerTitle: true),

      // Body
      body: Padding(
        padding: EdgeInsets.all(10),

        child: GridView.builder(
          // Total Items
          itemCount: galleryItems.length,

          // Grid Design
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),

          // Build Items
          itemBuilder: (context, index) {
            // Current Item
            final item = galleryItems[index];

            return GestureDetector(
              // Open Detail Screen
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(item: item),
                  ),
                );
              },

              child: Card(
                // Shadow
                elevation: 5,

                // Rounded Corners
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Section
                    Expanded(
                      child: ClipRRect(
                        // Rounded Top Corners
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),

                        child: Image.asset(
                          item['image']!,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Text Section
                    Padding(
                      padding: EdgeInsets.all(8),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            item['title']!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          // Date
                          Text(
                            item['date']!,
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Detail Screen
class DetailScreen extends StatelessWidget {
  // Receive Data
  final Map<String, String> item;

  // Constructor
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background Color
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          // Full Screen Image
          SizedBox.expand(
            child: Image.asset(item['image']!, fit: BoxFit.cover),
          ),

          // Dark Overlay
          Container(color: Colors.black.withValues(alpha: 0.4)),

          // Back Button
          Positioned(
            top: 40,
            left: 10,

            child: IconButton(
              // Icon
              icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),

              // Back Action
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          // Bottom Information Box
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,

            child: Container(
              // Padding
              padding: EdgeInsets.all(20),

              // Design
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    item['title']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  // Date
                  Text(
                    item['date']!,
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),

                  SizedBox(height: 10),

                  // Description
                  Text(
                    item['description']!,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
