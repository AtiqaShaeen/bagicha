import 'package:flutter/material.dart';

class HardinessScreen extends StatelessWidget {
  const HardinessScreen({Key? key}) : super(key: key);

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

  Widget _buildParagraph(String text, {TextAlign align = TextAlign.start, TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        text,
        textAlign: align,
        style: style ?? const TextStyle(fontSize: 16),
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

  Widget _buildExpandableTip(String title, String content) {
    return ExpansionTile(
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            content,
            style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hardiness Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Climate Hardiness Zones', icon: Icons.thermostat_outlined),
            _buildParagraph(
              'A plant\'s hardiness zone is based on it being planted in the ground - if you however decide to put the plant in a pot, this zone is no longer valid. Potted plants are a lot more sensitive to cold temperatures compared to plants in the ground.'
            ),
            const SizedBox(height: 6),
            Image.asset('assets/images/hardiness(3).png'),
            const SizedBox(height: 6),
            _buildSectionTitle('Hardiness and Potted Plants', icon: Icons.local_florist),
            _buildParagraph(
              'If you live in a hardiness zone that\'s too cold for your plants, you need to overwinter them. If they are also potted, you need to take extra care so they won\'t freeze during the colder months.'
            ),
            _buildParagraph(
              'Bagicha will give you a lowest recommended temperature in which your plant will survive outside in a pot. If your site is too cold we will inform you of this.',
              align: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            _buildParagraph(
              'However, keep in mind that this temperature is how much your plant can handle and not the temperature it prefers. If you place your plant in this temperature, it will probably suffer a bit - it could, for example, lose its leaves and flowers, start drooping, and its leaves might turn yellow -but it should survive and recover once it\'s placed in the recommended temperature again.'
            ),
            const SizedBox(height: 6),
            Image.asset('assets/images/hardiness(1).png'),
            const SizedBox(height: 6),
            _buildSectionTitle('Hardiness Zones Explained', icon: Icons.info_outline),
            _buildParagraph(
              'Your hardiness zone is based on where you live, and determines what plants you can grow in your area. A zone is defined by calculating the lowest mean temperature during a couple of winters.'
            ),

            _buildSectionTitle('Zone Calculation Example', icon: Icons.calculate),
            _buildParagraph(
              'If the minimum temperature during five different winters are the following:'
            ),
            _buildListItem('Winter 1: -10 °C (14 °F)'),
            _buildListItem('Winter 2: -12 °C (10.4 °F)'),
            _buildListItem('Winter 3: -16 °C (3.2 °F)'),
            _buildListItem('Winter 4: -10 °C (14 °F)'),
            _buildListItem('Winter 5: -4 °C (24.8 °F)'),
            _buildParagraph(
              'The mean temperature would then be: In Celsius: ((-10) + (-12) + (-16) + (-10) + (-4))/5 = -10.4 °C In Fahrenheit: (14 + 10.4 + 3.2 + 14 + 24.8)/5 = 13.3 °F Which would put you in hardiness zone: 8a'
            ),
            const SizedBox(height: 6),
            Image.asset('assets/images/hardiness(2).png'),
            const SizedBox(height: 6),
            _buildParagraph(
              'Zone 1a is the furthest to the north - hence being the coldest one, and Zone 13b is the hottest and situated in the south. Between each zone there\'s about 10 degrees, which would make Zone 2 10 degrees warmer than Zone 1.'
            ),
          ],
        ),
      ),
    );
  }
}
