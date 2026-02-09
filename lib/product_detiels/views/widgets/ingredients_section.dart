import 'package:flutter/material.dart';
import 'ingredient_chip.dart';

class IngredientsSection extends StatelessWidget {

  final List<String> ingredients;
  final List<String> emojis;

  const IngredientsSection({
    super.key,
    required this.ingredients,
    required this.emojis,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Ingredients",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(
              ingredients.length,
                  (index) => IngredientChip(
                text: ingredients[index],
                emoji: emojis[index],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
