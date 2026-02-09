import 'package:ass7/product_detiels/views/widgets/ingredients_section.dart';
import 'package:flutter/material.dart';
import '../../home/views/models/item_model.dart';
import 'widgets/description_section.dart';
import 'widgets/info_card.dart';
class ProductDetielsView extends StatefulWidget {
  const ProductDetielsView({super.key, required this.item});
  final ItemModel item;
  @override
  State<ProductDetielsView> createState() => _ProductDetielsViewState();
}
class _ProductDetielsViewState extends State<ProductDetielsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 330,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(widget.item.image),
                    ),
                  ),
                ),
                Container(
                  height: 280,
                  padding: const EdgeInsets.only(top: 50, left: 16),
                  alignment: Alignment.topLeft,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 18,
                        color: Colors.black,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Container(
                  height: 280,
                  padding: const EdgeInsets.only(top: 50, right: 16),
                  alignment: Alignment.topRight,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          widget.item.isFavorite = !widget.item.isFavorite;
                        });
                      },
                      icon:
                          widget.item.isFavorite
                              ? const Icon(Icons.favorite, color: Colors.red)
                              : const Icon(
                                Icons.favorite_border,
                                color: Colors.red,
                              ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.item.name,
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),

                      Text(
                        "\$${widget.item.price}",
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      InfoCard(
                        icon: Icons.star,
                        value: widget.item.rating,
                        label: widget.item.reviews,
                        iconColor: Colors.orange,
                      ),

                      InfoCard(
                        icon: Icons.access_time,
                        value: widget.item.timer,
                        label: "MINS",
                        iconColor: Colors.red,
                      ),

                      InfoCard(
                        icon: Icons.local_fire_department,
                        value: widget.item.calories,
                        label: "KCAL",
                        iconColor: Colors.redAccent,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  DescriptionSection(description: widget.item.description),
                  const SizedBox(height: 20),
                  const Text(
                    "Ingredients",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  IngredientsSection(
                    ingredients: widget.item.ingredients,
                    emojis: widget.item.emoji,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
