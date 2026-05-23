import 'package:classwork4/models/palidromescreen_model.dart';
import 'package:flutter/material.dart';

class PalidromescreenView extends StatefulWidget {
  const PalidromescreenView({super.key});

  @override
  State<PalidromescreenView> createState() => _PalidromescreenViewState();
}

class _PalidromescreenViewState extends State<PalidromescreenView> {
  final TextEditingController numberController = TextEditingController();
  final PalidromescreenModel model = PalidromescreenModel();
  String result = "";

  @override
  void dispose() {
    numberController.dispose();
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
              controller: numberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Enter Number"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final int number = int.tryParse(numberController.text) ?? 0;
                final bool isPalindrome = model.isPalindrome(number);

                setState(() {
                  result = isPalindrome
                      ? "$number is Palindrome"
                      : "$number is Not Palindrome";
                });
              },
              child: const Text("Check"),
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
