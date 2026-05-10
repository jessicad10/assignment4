import 'package:flutter/material.dart';

class GridScreen extends StatelessWidget {
  GridScreen({super.key});

  final List<Map<String, dynamic>> items = [
    {
      "name": "Burger",
      "image": "assets/images/burger.jpg",
      "color": Color(0xFFD6E84A)
    },
    {
      "name": "Pizza",
      "image": "assets/images/pizza.jpg",
      "color": Color(0xFFE8E8F2)
    },
    {
      "name": "Momo",
      "image": "assets/images/momo.jpg",
      "color": Color(0xFFF8D8E5)
    },
    {
      "name": "Cake",
      "image": "assets/images/cake.jpg",
      "color": Color(0xFFFF4FA3)
    },
    {
      "name": "Juice",
      "image": "assets/images/juice.jpg",
      "color": Color(0xFFE5E5E5)
    },
    {
      "name": "Fries",
      "image": "assets/images/fries.jpg",
      "color": Color(0xFF9EF2E3)
    },
    {
      "name": "Pasta",
      "image": "assets/images/pasta.jpg",
      "color": Color(0xFFD23CFF)
    },
    {
      "name": "Coffee",
      "image": "assets/images/coffee.jpg",
      "color": Color(0xFFF7C6CF)
    },
    {
      "name": "Sandwich",
      "image": "assets/images/sandwich.jpg",
      "color": Color(0xFF8AF0B7)
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Grid View",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.builder(
          itemCount: items.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.9,
          ),

          itemBuilder: (context, index) {
            return Card(
              elevation: 4,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              child: Container(
                decoration: BoxDecoration(
                  color: items[index]["color"],
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8),

                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),

                          child: Image.asset(
                            items[index]["image"],
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.broken_image, size: 28),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),

                      child: Text(
                        items[index]["name"],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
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