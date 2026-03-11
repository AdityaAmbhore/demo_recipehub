import 'package:flutter/material.dart';
import 'package:recipe_hub/views/category_recipes_page.dart';
import 'package:recipe_hub/views/quick_easy_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RecipeHub'),

        actionsPadding: EdgeInsets.all(12),
        actions: [Icon(Icons.search)],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick & Easy ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuickEasyPage(title: "Breakfast"),
                        ),
                      );
                    },
                    child: quickCard("🍳", "Breakfast"),
                  ),
                ),

                SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuickEasyPage(title: "Lunch"),
                        ),
                      );
                    },
                    child: quickCard("🍛", "Lunch"),
                  ),
                ),

                SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuickEasyPage(title: "Dinner"),
                        ),
                      );
                    },
                    child: quickCard("🍽️", "Dinner"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              "Categories",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
           GridView.count(
  crossAxisCount: 2,
  shrinkWrap: true,
  physics: NeverScrollableScrollPhysics(),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  children: [
    categoryCard("Indian", Colors.orange, context),
    categoryCard("Chinese", Colors.red, context),
    categoryCard("Italian", Colors.green, context),
    categoryCard("Desserts", Colors.pink, context),
  ],
),
            SizedBox(height: 15),
            Text(
              " Popular Recipes",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            SizedBox(
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return PopularRecipeCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget quickCard(String emoji, String title) {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        Text(emoji, style: TextStyle(fontSize: 32)),
        SizedBox(height: 6),
        Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
}

Widget categoryCard(String title, Color color, BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryRecipesPage(
            categoryName: title,
          ),
        ),
      );
    },
    child: Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

Widget PopularRecipeCard() {
  return Container(
    height: 200,
    margin: EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: Colors.grey,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 120,

          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                'https://plus.unsplash.com/premium_photo-1664478288635-b9703a502393?w=1000&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fHBhc3RhfGVufDB8fDB8fHww',
              ),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pasta Alfredo",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text("20 min | ⭐ 4.8", style: TextStyle(color: Colors.black54)),
            ],
          ),
        ),
      ],
    ),
  );
}
