import 'package:classwork4/models/arithmeticscreen_model.dart';
import 'package:flutter/material.dart';

class ArithmeticscreenView extends StatefulWidget {
  const ArithmeticscreenView({super.key});
  @override
  State<ArithmeticscreenView> createState() => _ArithmeticViewState();
}

class _ArithmeticViewState extends State<ArithmeticscreenView> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  final ArithmeticscreenModel model = ArithmeticscreenModel();

  int result = 0;

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "First Number"),
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Second Number"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final int first = int.tryParse(firstController.text) ?? 0;

                final int second = int.tryParse(secondController.text) ?? 0;

                setState(() {
                  result = model.add(first, second);
                });
              },
              child: const Text("Add"),
            ),

            const SizedBox(height: 20),

            Text("Result: $result", style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}