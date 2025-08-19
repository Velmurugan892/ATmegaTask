import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../widgets/restaurant_card.dart';
import '../screens/datail_screen.dart';
import '../screens/add_restaurant.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Sample restaurant list
  List<Restaurant> restaurants = [
    Restaurant(
      name: "Spice Hub",
      cuisine: "Indian",
      address: "123 Main Street",
      rating: 4.5,
      image: "assets/images/sample.jpg",
    ),
    Restaurant(
      name: "Pizza Town",
      cuisine: "Italian",
      address: "45 Lake Road",
      rating: 4.2,
      image: "assets/images/sample.jpg",
    ),
  ];

  // Navigate to add restaurant form
  void _addRestaurant() async {
    final newRestaurant = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  AddRestaurantScreen()),
    );

    if (newRestaurant != null && newRestaurant is Restaurant) {
      setState(() {
        restaurants.add(newRestaurant);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurants"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(restaurant: restaurant),
                ),
              );
            },
            child: RestaurantCard(restaurant: restaurant),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addRestaurant,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
