import 'package:flutter/material.dart';
import 'dish_details_screen.dart';

class Dish {
  final String name;
  final String description;
  final double price;
  final String imagePath;

  Dish(this.name, this.description, this.price, this.imagePath);
}

class DishListScreen extends StatelessWidget {
  const DishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Dish> dishes = [
      Dish("برجر", "لحم طازج مع جبن", 25.0, "assets/برجر.png"),
      Dish("بيتزا", "بيتزا إيطالية بالجبن", 30.0, "assets/بيتزا.jpg"),
      // Dish("سلطة", "سلطة صحية بالخضار", 15.0, "assets/سلطة-فواكه.jpg"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Spacer(),
            Text('قائمة الأكلات'),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 163, 119, 22),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 201, 156, 23),
              Color.fromARGB(255, 81, 1, 1)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.80,
          ),
          itemCount: dishes.length,
          itemBuilder: (context, index) {
            final dish = dishes[index];
            return Card(
              color: Colors.white.withOpacity(0.20),
              child: InkWell(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DishDetailsScreen(dish: dish),
                    ),
                  );
                  if (result != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result)),
                    );
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(dish.imagePath, width: 190, height: 190),
                      const SizedBox(height: 12),
                      Text(
                        dish.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${dish.price} ريال',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 14, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
