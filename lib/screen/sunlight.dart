import 'package:flutter/material.dart';

class SunlightScreen extends StatelessWidget {
  const SunlightScreen({Key? key}) : super(key: key);

  Widget _buildSectionTitle(String text, {String? imagePath}) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          if (imagePath != null) ...[
            const SizedBox(height: 8),
            Image.asset(imagePath),
          ],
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
        title: const Text('Sunlight Guide'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          _buildSectionTitle("Plants & Light", imagePath: 'assets/images/sunlight(1).png'),
          _buildParagraph(
              "Light is essential for plants because it enables them to perform photosynthesis. "
              "While all plants need light, the intensity and duration of light they require can vary depending on the species."),

          _buildSectionTitle("Full Sun"),
          _buildParagraph(
              "Plants requiring full sun need at least 6 hours of direct sunlight daily and thrive best near sun-drenched windows, such as a south-facing window (or north-facing in the southern hemisphere). "
              "No barriers like curtains or trees should block this light."),
            _buildParagraph(
                "Suitable plants include Aloes, Succulents, Cacti, and Palm trees. You may also see terms like \"bright light\" or \"direct light\" used."),

          _buildSectionTitle("Part Sun, Part Shade", imagePath: 'assets/images/sunlight(3).png'),
          _buildParagraph(
              "Plants suited to this light typically grow on forest floors where they receive filtered sunlight for only part of the day."),
            _buildParagraph(
                "Examples include ferns, calatheas, begonias, and peperomias."),

            _buildSectionTitle("Shade"),
            _buildParagraph(
                "Shade-loving plants prefer indirect light and are great for spots like corners, shaded patios, or bathrooms."),
            _buildParagraph(
                "Plants like snake plants, ZZ plants, pothos, and peace lilies thrive in these conditions."),

            _buildSectionTitle("Dark", imagePath: 'assets/images/sunlight(3).png'),
            _buildParagraph(
                "While some plants tolerate low light, no plant can survive in complete darkness. Even shade plants need some light exposure, as all plants need light to survive."),

            _buildSectionTitle("Signs of Incorrect Lighting"),
            _buildParagraph("Not Enough Light:"),
            _buildListItem("Yellowing leaves"),
            _buildListItem("Leggy growth"),
            _buildListItem("Leaning towards the light"),
            _buildListItem("Persistently damp soil"),

            _buildParagraph("Too Much Light:"),
            _buildListItem("Scorched leaf edges"),
            _buildListItem("Faded foliage"),
            _buildListItem("Crispy tips"),
            _buildListItem("Wilting even with proper watering"),

            _buildSectionTitle("For the Plant Nerd"),
            _buildExpandableTip(
              "Light Wavelengths and Growth",
              "Different wavelengths of light affect plant growth in various ways, influencing photosynthesis and flowering."
            ),
            _buildExpandableTip(
              "East-facing Windows",
              "East-facing windows provide ideal morning light that is gentle and beneficial for many plants."
            ),
            _buildExpandableTip(
              "Rotating Plants",
              "Rotating your plants regularly ensures even light exposure and balanced growth."
            ),
            _buildExpandableTip(
              "Clean Leaves",
              "Clean leaves absorb light more efficiently, so dusting your plants can help them thrive."
            ),
          ],
        ),
      ),
    );
  }
}
