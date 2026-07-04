import 'package:flutter/material.dart';

class CleaningScreen extends StatelessWidget {
  const CleaningScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cleaning Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Why Clean Your Plants? ✨🪴',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(1).png'),
            const SizedBox(height: 24),
            
            const Text(
              'Cleaning your plants removes dust that blocks sunlight, prevents pests, and helps the plant breathe better. Keeping leaves clean keeps your plants healthy and thriving!',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'When to Clean',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(1).png'),
            const SizedBox(height: 24),
            const Text(
              'Clean your plants once every 2–4 weeks or whenever you see dust on the leaves. If your plant lives near a window, fan, or kitchen, it may need more frequent care.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Wiping Leaves',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(3).png'),
            const SizedBox(height: 24),
            const Text(
              'For most houseplants with large, smooth leaves, wiping them gently with a damp cloth or sponge removes dust effectively. Hold the leaf from beneath to support it, and gently wipe top and bottom with a soft cloth or microfiber pad.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Showering Your Plant',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(4).png'),
            const SizedBox(height: 24),
            const Text(
              'Place your plant in the shower or sink and rinse it with lukewarm water. This gives it a quick dust and pest rinse. Let it drain well after. This works best for plants like palms, spider plants, or ferns.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Using a Brush',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(5).png'),
            const SizedBox(height: 24),
            const Text(
              'Use a soft brush or small paintbrush to gently clean leaves without damaging them. This is great for fuzzy or delicate-leafed plants like African violets.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Leaf Shine? Not Really.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(6).png'),
            const SizedBox(height: 24),
            const Text(
              'Avoid using oils or sprays that make leaves look glossy—they can clog pores and attract dust. A damp cloth is all you need!',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Cleaning the Pot & Soil Surface',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/cleaning(7).png'),
            const SizedBox(height: 24),
            const Text(
              'Wipe the outside of the pot and remove fallen leaves or debris from the soil surface to prevent mold or pests.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Aftercare & Bonus Tips',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'After cleaning, place your plant back in its usual spot. You might notice it looking perkier as it can absorb more light!',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            const Text(
              '🌿 Tip: Cleaning your plants can be relaxing for you and refreshing for them—make it part of your plant care ritual!',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
