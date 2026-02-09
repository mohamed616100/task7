import 'package:flutter/material.dart';

import '../../../home/views/models/item_model.dart';

class CartItemTile extends StatefulWidget {
  final ItemModel item;

  const CartItemTile({
    super.key,
    required this.item,
  });

  @override
  State<CartItemTile> createState() => _CartItemTileState();
}

class _CartItemTileState extends State<CartItemTile> {

  void increase() {
    setState(() {
      widget.item.quantity++;
    });
  }

  void decrease() {
    if (widget.item.quantity > 1) {
      setState(() {
        widget.item.quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),

        leading: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(
              widget.item.image,
              width: 65,
              height: 65,
              fit: BoxFit.cover,
            ),
        ),
        title: Text(
          widget.item.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),

            Text(
              "Size: ${widget.item.size}",
              style: TextStyle(color: Colors.grey[600]),
            ),

            const SizedBox(height: 2),

            const Text(
              "Burger Palace",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),

        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [

              IconButton(
                icon: const Icon(Icons.remove, size: 18),
                onPressed: decrease,
              ),

              Text(
                widget.item.quantity.toString(),
                style: const TextStyle(fontSize: 16),
              ),

              IconButton(
                icon: const Icon(Icons.add, size: 18),
                onPressed: increase,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
