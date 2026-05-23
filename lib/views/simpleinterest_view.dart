import 'package:classwork4/models/simpleinterest_model.dart';
import 'package:flutter/material.dart';

class SimpleinterestView extends StatefulWidget {
  const SimpleinterestView({super.key});

  @override
  State<SimpleinterestView> createState() => _SimpleInterestViewState();
}

class _SimpleInterestViewState extends State<SimpleinterestView> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  final SimpleinterestModel model = SimpleinterestModel();

  double result = 0;

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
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
              controller: principalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Principal"),
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Rate (%)"),
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Time (years)"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final double p = double.tryParse(principalController.text) ?? 0;

                final double r = double.tryParse(rateController.text) ?? 0;

                final double t = double.tryParse(timeController.text) ?? 0;

                setState(() {
                  result = model.calculate(p, r, t);
                });
              },
              child: const Text("Calculate"),
            ),

            const SizedBox(height: 20),

            Text(
              "Simple Interest: $result",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}