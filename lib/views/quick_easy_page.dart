import 'package:flutter/material.dart';

class QuickEasyPage extends StatelessWidget {
  final String title;

  const QuickEasyPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Filters Row
            Row(
              children: [
                filterChip("Veg"),
                SizedBox(width: 10),
                filterChip("≤ 20 min"),
                SizedBox(width: 10),
                filterChip("Easy"),
              ],
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: 6,
                itemBuilder: (context, index) {
                  return recipeCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget filterChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: TextStyle(fontSize: 14)),
    );
  }

  Widget recipeCard() {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.grey[100],
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [

        // Image
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
          ),
        ),

        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Recipe Name",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),

                Row(
                  children: [
                    Icon(Icons.timer, size: 16, color: Colors.grey),
                    SizedBox(width: 4),
                    Text("15 min"),
                  ],
                ),

                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.amber),
                    SizedBox(width: 4),
                    Text("4.7"),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    ),
  );
  }
}
