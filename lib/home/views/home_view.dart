import 'package:ass7/home/views/widgets/food_item.dart';
import 'package:ass7/home/views/widgets/offer_slider.dart';
import 'package:flutter/material.dart';
import 'models/item_model.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Food Delivery",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        actions: const [
          Icon(Icons.shopping_cart, color: Colors.black, size: 30),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            //search
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.red),
                  hintText: "Search for food",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 50),
            const OfferSlider(),
            const Text(
              "Feature Offer",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            itemCount: itemList.length,
            itemBuilder: (context, index) {
              return FoodTile(
                 itemModel: itemList[index],
              );
            },
          ),
        ),

          ],
        ),
      ),
    );
  }
}
