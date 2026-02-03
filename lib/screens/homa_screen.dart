import 'dart:ffi';

import 'package:coffe_app/componants/drink.dart';
import 'package:coffe_app/model/drink_model.dart';
import 'package:coffe_app/screens/drink_details.dart';
import 'package:flutter/material.dart';

class HomaScreen extends StatefulWidget {
  HomaScreen({super.key});

  @override
  State<HomaScreen> createState() => _HomaScreenState();
}

class _HomaScreenState extends State<HomaScreen> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          children: [
            SizedBox(height: 35),
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: DrinkModel.drink.length,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    builder: (context, child) {
                      double offset = 0;
                      if (controller.hasClients) {
                        offset = controller.offset / 130 - index;
                      }
                      offset = offset.clamp(0, 2);
                      return Transform.scale(
                        scale: 1 - (offset * 0.2),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => DrinkDetails(),));
                          },
                          child: Drink(
                            image: DrinkModel.drink[index].image,
                            name: DrinkModel.drink[index].name,
                            description: DrinkModel.drink[index].description,
                          ),
                        ),
                      );
                    },
                    animation: controller,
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
