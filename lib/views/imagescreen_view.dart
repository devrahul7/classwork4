import 'package:flutter/material.dart';

class ImagescreenView extends StatelessWidget {
  const ImagescreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = List.generate(
      50,
      (index) => 'https://picsum.photos/seed/${index + 1}/400/250',
    );

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: GridView.builder(
        itemCount: imageUrls.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemBuilder: (context, index) {
          return Image.network(imageUrls[index], fit: BoxFit.cover);
        },
      ),
    );
  }
}