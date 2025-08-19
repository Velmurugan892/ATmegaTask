import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class DetailScreen extends StatelessWidget {
  final Restaurant restaurant;

  const DetailScreen({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(restaurant.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(restaurant.image, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(restaurant.name,
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(restaurant.cuisine,
                      style: TextStyle(fontSize: 18, color: Colors.grey[700])),
                  SizedBox(height: 8),
                  Text("Rating: ⭐ ${restaurant.rating}"),
                  SizedBox(height: 8),
                  Text("Address: ${restaurant.address}"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
