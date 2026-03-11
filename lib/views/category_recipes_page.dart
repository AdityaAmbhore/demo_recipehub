import 'package:flutter/material.dart';

class CategoryRecipesPage extends StatelessWidget {
  final String categoryName;

  const CategoryRecipesPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Container(
                width: 60,
                height: 60,
                color: Colors.grey[400],
              ),
              title: Text("$categoryName Recipe ${index + 1}"),
              subtitle: Text("20 min • ⭐ 4.${index + 3}"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}