import 'package:flutter/material.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({Key? key}) : super(key: key);

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _currentReviewIndex = 0;

  final List<Map<String, String>> reviews = [
    {
      'username': 'Muhammad Muzamil',
      'date': '05/30/2025',
      'title': 'Great app!',
      'body': 'I have used this app for years now, and I don’t know where I’d be without it. Keeps my 60+ plants alive and happy! Developers are great and have made useful improvements to the app over the years.',
    },
    {
      'username': 'Sarah Khan',
      'date': '04/15/2025',
      'title': 'Very helpful',
      'body': 'The plant identifier and care schedules have made plant care so much easier. Highly recommend Planta Premium!',
    },
    {
      'username': 'Ali Raza',
      'date': '03/10/2025',
      'title': 'Love the reminders',
      'body': 'The reminders keep me on track with watering and fertilizing. My plants have never been healthier.',
    },
  ];

  final List<Map<String, dynamic>> features = [
    {
      'icon': Icons.help_outline,
      'title': 'Plant identifier',
      'subtitle': 'Scan a plant and find out the name and how to care for it',
      'color': Colors.yellow.shade100,
    },
    {
      'icon': Icons.biotech,
      'title': 'Disease detector',
      'subtitle': 'Identify and diagnose plant diseases to keep them healthy',
      'color': Colors.green.shade100,
    },
    {
      'icon': Icons.healing,
      'title': 'Treatment',
      'subtitle': 'Get expert guidance on how to treat plant issues effectively',
      'color': Colors.blue.shade100,
    },
  ];

  final List<Map<String, dynamic>> featureComparison = [
    {
      'feature': 'Water schedule',
      'free': true,
      'premium': true,
    },
    {
      'feature': 'Search Plant',
      'free': true,
      'premium': true,
    }, 
    {
      'feature': 'Fertilizing, misting, repotting',
      'free': true,
      'premium': true,
    },
    {
      'feature': 'Plant identifier',
      'free': false,
      'premium': true,
    },
    {
      'feature': 'Disease detector',
      'free': false,
      'premium': true,
    },
  ];

  final List<String> faqQuestions = [
    'Will the subscription be charged in one sum or per month?',
    'Can I get a refund if I change my mind?',
    'Is this a one-time payment or will it renew automatically?',
    'How do I cancel my subscription?',
  ];

  void _onReviewPageChanged(int index) {
    setState(() {
      _currentReviewIndex = index;
    });
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.green),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          const Text(
            'What is Bagicha Premium?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(Map<String, dynamic> feature) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: feature['color'],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.green.shade700,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(feature['icon'], color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  feature['subtitle'],
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationDots() {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        children: List.generate(
          reviews.length,
          (index) => Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _currentReviewIndex == index ? Colors.green.shade700 : Colors.grey.shade400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesComparisonTable() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(3),
          1: FlexColumnWidth(1.5),
          2: FlexColumnWidth(1.5),
        },
        border: TableBorder.all(color: Colors.green.shade100),
        children: [
          TableRow(
            decoration: BoxDecoration(color: Colors.green.shade100),
            children: const [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Feature', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Free', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Premium', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          ...featureComparison.map((feature) {
            return TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(feature['feature']),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    feature['free'] ? Icons.check_circle : Icons.lock_outline,
                    color: feature['free'] ? Colors.green : Colors.grey,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    feature['premium'] ? Icons.check_circle : Icons.lock_outline,
                    color: feature['premium'] ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildPricingCTA() {
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: screenHeight * 0.35,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.yellow.shade700,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Only PKR 1500/month',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'billed Rs 18,000.00 per year',
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade900,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {},
                child: const Text(
                  'Start 12 months plan',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Other plans',
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildFAQSection() {
    final List<String> faqAnswers = [
      'The subscription is charged as a yearly sum of Rs 18,000.00, equivalent to PKR 1500/month.',
      'Refunds are subject to our refund policy. Please contact support for assistance.',
      'This is a yearly subscription that will renew automatically unless cancelled.',
      'You can cancel your subscription anytime from your account settings or by contacting support.',
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'F.A.Q.',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 12),
          ...faqQuestions.asMap().entries.map((entry) {
            int idx = entry.key;
            String question = entry.value;
            return Card(
              color: Colors.green.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ExpansionTile(
                title: Text(
                  question,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Text(
                      faqAnswers[idx],
                      style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildContactUsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Do you have any other questions?',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade900,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Contact us',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              ...features.map(_buildFeatureCard).toList(),
              _buildFeaturesComparisonTable(),
              _buildFAQSection(),
              _buildContactUsSection(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildPricingCTA(),
    );
  }

}
