import 'package:ass7/home/views/models/item_model.dart';
import 'package:flutter/material.dart';
import '../../../product_detiels/views/product_detiels_view.dart';
class FoodTile extends StatelessWidget {
  final ItemModel itemModel;
  const FoodTile({
    super.key, required this.itemModel,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ListTile(
            contentPadding: const EdgeInsets.all(8),
            leading: InkWell(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetielsView(item: itemModel),
                  ),
                );
              },
              child: Container(
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(itemModel.image,)
                  )
                ),
              ),
            ),

            title: Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              itemModel.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            subtitle: Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              itemModel.description,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 15,
              ),
            ),
           trailing: ElevatedButton(
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${itemModel.name} added to cart"),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Add to Cart",
                style: TextStyle(fontSize: 13),
              ),
            ),
        ),
    );
  }
}
