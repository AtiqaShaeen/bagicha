import 'package:flutter/material.dart';

class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({Key? key}) : super(key: key);

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  bool _showDetails = false;

  Widget _buildSectionTitle(String text, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 22, color: Colors.green.shade700),
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("•  ", style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Temperature Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Image.asset('assets/images/temperature(2).png'),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    _showDetails = !_showDetails;
                  });
                },
                child: Text(_showDetails ? 'Hide Details' : 'More Details'),
              ),
            ),
            if (_showDetails) ...[
            _buildSectionTitle('Summer & Winter Temperatures', icon: Icons.thermostat),
            _buildParagraph(
              'These are the recommended temperatures for your plant - in which it thrives. It can withstand more, but to make sure it\'s happy and healthy this is what you should try and stick to.'
            ),
            _buildParagraph(
              'Depending on where your plant comes from, it might require a lower temperature during the winter.'
            ),
            const SizedBox(height: 6),
            Image.asset('assets/images/temperature(1).png'),
            const SizedBox(height: 6),
              _buildSectionTitle('Tropical Plants', icon: Icons.local_florist),
              _buildParagraph(
                'Most of our houseplants come from tropical areas, and are used to a temperature of about 65-80 °F (18-24 °C) all year round. This is why they are so suitable for our indoor environments.'
              ),
              _buildParagraph(
                'But although the indoor temperature is right for these plants, the amount of sunlight hours might not be enough during the winter months -depending on where you live. Lack of sunlight can cause issues like dropping of the leaves, fading of leaf color and dry leaf edges as the indoor air gets too dry.'
              ),
              const SizedBox(height: 6),
            Image.asset('assets/images/temperature(3).png'),
            const SizedBox(height: 6),
              _buildParagraph('Examples of tropical plants'),
              _buildListItem('Monstera'),
              _buildListItem('Chinese Money Plant'),
              _buildListItem('Calatheas'),
              _buildListItem('Philodendron'),

              _buildSectionTitle('Arid / Desert Plants', icon: Icons.wb_sunny),
              _buildParagraph(
                'Some succulents, like cacti and echeveria, originate from arid climates where it\'s very hot and dry. Temperatures can, however, drop a bit during the winter in these areas, which might be necessary if you want this plant to bloom.'
              ),
              _buildParagraph(
                'If you\'re only interested in keeping it alive, you are all set with your indoor climate all year round.'
              ),
              const SizedBox(height: 6),
              Image.asset('assets/images/temperature(4).png'),
              const SizedBox(height: 6),
              _buildSectionTitle('Temperate & Continental Plants', icon: Icons.park),
              _buildParagraph(
                'Plants from these climates are used to having a lower temperature during the winter - when they go into a dormant state. For some plants, the dormant state includes shedding of the leaves.'
              ),
              _buildParagraph(
                'What temperature these plants want during the winter depends on where they come from, so make sure to check in Planta what temperature it prefers.'
              ),
              _buildParagraph(
                'Problems that can arise if you put this type of plant in room-temperature conditions all year round is that they get weak and risk getting infected with pests. They can also lose all of their leaves - even though in normal cases they keep them.'
              ),
              const SizedBox(height: 6),
              Image.asset('assets/images/temperature(5).png'),
              const SizedBox(height: 6),
              _buildParagraph('Example of temperate and continental plants'),
              _buildListItem('Olive trees'),
              _buildListItem('Ficus, Geraniums'),
              _buildListItem('Rosemary'),
            ],
          ],
        ),
      ),
    );
  }
}
