import 'package:flutter/material.dart';

class MistingScreen extends StatelessWidget {
  const MistingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Misting Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Why Mist Your Plants? 🌫️🌿',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/misting(1).png'),
            const SizedBox(height: 24),
            const Text(
              'Misting helps increase humidity, keeps leaves clean, and mimics a plant’s natural tropical environment. It\'s a quick way to show your leafy friends some love!',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Which Plants Like Misting?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/misting(2).png'),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '✅ Mist-Friendly',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Ferns, calatheas, peperomias, and other tropical plants enjoy regular misting.'),
                    ],
                  ),
                ),
                SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '🚫 Do Not Mist',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text('Succulents, cacti, and fuzzy-leaved plants do not need misting and may develop mold or rot if misted.'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'How to Mist Properly',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/misting(3).png'),
            const SizedBox(height: 24),
            const Text(
              '• Use a clean spray bottle with room-temperature water.\n'
              '• Mist in the morning so leaves can dry before nightfall.\n'
              '• Spray lightly on the top and bottom of leaves, avoiding soaking.\n'
              '• Mist around the plant too — this helps raise humidity.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Best Time to Mist',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Misting is best done in the early morning or during the day when humidity is low. Avoid misting late at night, as it can encourage fungal issues.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'How Often Should You Mist?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Image.asset('assets/images/misting(4).png'),
            const SizedBox(height: 24),
            const Text(
              'Frequency depends on the plant and environment. In dry climates or heated indoor spaces, mist every 2–3 days. For plants near humidifiers or bathrooms, once a week may be enough.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              'Tips & Tricks',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '• Group plants together to boost humidity naturally.\n'
              '• Use a humidity meter to monitor your plant’s environment.\n'
              '• Wipe the leaves occasionally after misting to keep them clean and healthy.',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            const Text(
              '💧 Tip: Misting is a quick humidity boost, not a substitute for watering. Keep your plant’s needs in mind!',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
