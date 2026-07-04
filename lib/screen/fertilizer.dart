import 'package:flutter/material.dart';

class FertilizerScreen extends StatelessWidget {
  const FertilizerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fertilizing Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Fertilizing Guide',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '🌱 Spring (March to May): every 2–3 weeks\n'
              '☀️ Summer (June to August): every 10–14 days\n'
              '🍂 Fall (September to November): once a month\n'
              '❄️ Winter (December to February): rarely or not at all, as most plants are dormant.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            const Text(
              'Fertilizing needs vary throughout the year. Most plants require more nutrients during active growing seasons like spring and summer.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/fertilizer(1).png'),
            const SizedBox(height: 24),
            const Text(
              'How to Fertilize',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Fertilizing boosts plant health by providing essential nutrients, but it should always be done on moist soil to prevent root burn. '
              'Over-fertilizing can harm plants; it\'s better to start small and observe the plant’s response.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/fertilizer(5).png'),
            const SizedBox(height: 24),
            const Text(
              'Liquid Fertilizer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Liquid fertilizers are mixed with water and applied while watering. They act quickly and are ideal for active growth, typically used every 2–3 weeks during spring and summer.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/fertilizer(2).png'),
            const SizedBox(height: 24),
            const Text(
              'Slow-Release Fertilizer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pellets or granules release nutrients slowly over time, making them suitable for low-maintenance care and requiring application only once every few months.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/fertilizer(4).png'),
            const SizedBox(height: 24),
            
            const Text(
              'Organic Fertilizer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Natural alternatives such as compost, worm castings, or seaweed extracts enrich soil quality and should be applied every 4–6 weeks during the growing season to build healthier roots and soil.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 12),
            Image.asset('assets/images/fertilizer(3).png'),
            const SizedBox(height: 24),
            
            const Text(
              '💡 Tip: When in doubt, fertilize less. Overfeeding can cause brown tips or leaf drop. Most plants prefer a lighter hand when it comes to nutrients.',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
