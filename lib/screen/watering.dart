import 'package:flutter/material.dart';

class WateringScreen extends StatelessWidget {
  const WateringScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watering Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Water chart',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/chart.png'),
            const SizedBox(height: 12),
            const Text(
              'Water frequency per month',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Plants need different amounts of water depending on the time of year. '
              'This chart helps visualize how watering frequency changes across the seasons. '
              'Adjust your watering schedule accordingly to keep your plants healthy and happy.',
              style: TextStyle(fontSize: 14),
            ),
            
            const Text(
              'How to water',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/watering(1).png'),
            const SizedBox(height: 24),
            const Text(
              'Feel the soil: the top layer should be dry, while the layer just beneath can be slightly moist. '
              'Do not water if the soil is still moist. Wait and check again in a day or two if unsure. '
              'Most plants aren\'t too picky—choose a watering method that works for you.',
              style: TextStyle(fontSize: 14),
            ),
            
            const Text(
              'Water over the soil',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/watering(2).png'),
            const SizedBox(height: 24),
            
            const Text(
              '1. Use a watering can or place the plant under a tap.\n'
              '2. Water until it drains from the bottom.\n'
              '3. Ensure any collected water in trays is emptied.\n'
              '4. Allow excess water to drain before returning the plant to its spot.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/watering(3).png'),
            const SizedBox(height: 24),
            const Text(
              '🌱 Plants can be drama queens when they dry up—give them water and they’ll perk right back up!',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
            
            const Text(
              'Bottom watering',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/watering(5).png'),
            const SizedBox(height: 24),
            const Text(
              'Place the pot in a bowl or tray of water and allow it to soak up water for 15–30 minutes before removing and draining excess water.',
              style: TextStyle(fontSize: 14)),
            const SizedBox(height: 24),
            const Text(
              'Water bath',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/watering(4).png'),
            const SizedBox(height: 24),
            const Text(
              'Submerge the base of the pot in a tub or sink filled with water (about 1/3 the pot’s height), '
              'let the plant soak for around 30 minutes, then allow it to drain before putting it back in place.',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
