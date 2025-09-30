import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:room23/components/food.dart';

class FoodTitle extends StatelessWidget {
  final Food food;

  const FoodTitle({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.only(left: 25),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(food.imagepath, height: 120),
          const SizedBox(height: 10),
          Text(food.name,
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 20,
              )),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${food.price}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  const SizedBox(width: 5),
                  Text(food.rating, style: const TextStyle(color: Colors.grey)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
