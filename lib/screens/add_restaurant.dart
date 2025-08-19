import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class AddRestaurantScreen extends StatefulWidget {
  @override
  _AddRestaurantScreenState createState() => _AddRestaurantScreenState();
}

class _AddRestaurantScreenState extends State<AddRestaurantScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = "";
  String cuisine = "";
  String address = "";
  double rating = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Restaurant")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Restaurant Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter restaurant name" : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Cuisine Type"),
                validator: (value) =>
                    value!.isEmpty ? "Enter cuisine type" : null,
                onSaved: (value) => cuisine = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Address"),
                validator: (value) =>
                    value!.isEmpty ? "Enter address" : null,
                onSaved: (value) => address = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Rating"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Enter rating" : null,
                onSaved: (value) => rating = double.parse(value!),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Submit"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newRestaurant = Restaurant(
                      name: name,
                      cuisine: cuisine,
                      address: address,
                      rating: rating,
                      image: "assets/images/sample.jpg",
                    );
                    Navigator.pop(context, newRestaurant);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
