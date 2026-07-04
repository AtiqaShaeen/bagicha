import 'package:flutter/material.dart';

class RepottingScreen extends StatelessWidget {
  const RepottingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Repotting Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'When to Repot 🌿📦🌱',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Common signs your plant needs repotting include roots growing out of drainage holes, slowed growth, water running straight through the pot, or the plant looking too large for its container.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(1).png'),
            const SizedBox(height: 24),
            const Text(
              'General Steps to Repot a Plant',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '1) Water the plant the day before\n'
              '2) Gently remove the plant from its old pot\n'
              '3) Loosen the roots\n'
              '4) Choose a pot 1–2 inches larger\n'
              '5) Add fresh potting mix\n'
              '6) Place the plant and fill in with soil\n'
              '7) Water thoroughly after repotting',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Top-Up Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'A mild form of repotting where the top layer of old soil is removed and replaced with fresh mix, often used when a plant doesn\'t need full repotting yet. Perfect for large plants or minor refreshes.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(2).png'),
            const SizedBox(height: 24),
            const Text(
              'Full Repot',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'The standard repotting process for when a plant has outgrown its container or the soil is depleted. Loosen roots and give the plant more space to grow.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(3).png'),
            const SizedBox(height: 24),
            const Text(
              'Root Pruning',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'A more advanced method used when plants are root-bound. After removing the plant, some outer roots are carefully trimmed before placing it back into a same-size or slightly larger pot with new soil. Be gentle and do not over-prune.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(4).png'),
            const SizedBox(height: 24),
            const Text(
              'Up-Potting',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Moving the plant to a larger pot to encourage new growth. Great for rapidly growing plants or those recovering from stress.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(5).png'),
            const SizedBox(height: 24),
            const Text(
              'Aftercare Tips',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'After repotting, your plant needs time to settle. Keep it in a shaded spot, don\'t fertilize right away, and avoid overwatering during the first week.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/reporting(6).png'),
            const SizedBox(height: 24),
            const Text(
              '🪴 Tip: Most plants only need repotting once every 12–18 months. If it\'s thriving, let it be!',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
