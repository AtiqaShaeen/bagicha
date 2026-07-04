import 'package:flutter/material.dart';
import 'home.dart';
import 'search.dart';
import 'digital_garden.dart';
import 'profile.dart';
import 'premium.dart';

class DiseaseDetectorScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final int selectedIndex;

  const DiseaseDetectorScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.selectedIndex = 1,
  });

  @override
  State<DiseaseDetectorScreen> createState() => _DiseaseDetectorScreenState();
}

class _DiseaseDetectorScreenState extends State<DiseaseDetectorScreen> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => HomeScreen(
                userName: widget.userName,
                userEmail: widget.userEmail,
                userUid: widget.userUid,
                selectedIndex: 0,
              ),
        ),
      );
    } else if (index == 1) {
      // Already on DiseaseDetectorScreen, do nothing or maybe pop to root
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => SearchScreen(
                userName: widget.userName,
                userEmail: widget.userEmail,
                userUid: widget.userUid,
                selectedIndex: 2,
              ),
        ),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => DigitalGardenScreen(
                userName: widget.userName,
                userEmail: widget.userEmail,
                userUid: widget.userUid,
                selectedIndex: 3,
              ),
        ),
      );
    } else if (index == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => ProfileScreen(
                userName: widget.userName,
                userEmail: widget.userEmail,
                userUid: widget.userUid,
                selectedIndex: 4,
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Doctor',
          style:
              theme.appBarTheme.titleTextStyle?.copyWith(
                fontWeight: FontWeight.bold,
              ) ??
              TextStyle(
                color: theme.appBarTheme.foregroundColor,
                fontWeight: FontWeight.bold,
              ),
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: theme.appBarTheme.elevation ?? 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Image.asset(
                'assets/images/disease.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),
            // Description Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color:
                    theme.brightness == Brightness.light
                        ? const Color(0xFF66BB6A) // Light green for light mode
                        : const Color(
                          0xFF2A2D2A,
                        ), // Dark gray-green for dark mode
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    'Explore issues by plant parts, based on your added plants or explore the pests section',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color:
                          theme.brightness == Brightness.light
                              ? Colors
                                  .black // Black text for light mode
                              : Colors.white, // White text for dark mode
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => PremiumScreen()),
                      );
                    },
                    icon: Image.asset(
                      'assets/images/disease_logo.png',
                      height: 55,
                      width: 55,
                    ),
                    label: Text(
                      'Auto diagnose',
                      style: TextStyle(
                        color:
                            theme.brightness == Brightness.light
                                ? Colors
                                    .white // White text for light mode button
                                : Colors
                                    .black, // Black text for dark mode button
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          theme.brightness == Brightness.light
                              ? const Color(
                                0xFF2E7D32,
                              ) // Dark green for light mode
                              : const Color(
                                0xFF81C784,
                              ), // Light green for dark mode
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Browse common issues section
            Text(
              'Browse common issues',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Choose the part that seems most affected',
              style: textTheme.labelMedium?.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = (constraints.maxWidth - 24) / 3;
                  final items = [
                    {'label': 'Pests', 'icon': Icons.bug_report},
                    {'label': 'Leaves', 'icon': Icons.grass},
                    {'label': 'Stems', 'icon': Icons.local_florist},
                    {'label': 'Flowers', 'icon': Icons.local_florist},
                    {'label': 'Roots', 'icon': Icons.device_hub},
                    {'label': 'Soil', 'icon': Icons.terrain},
                  ];
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _buildPartButton(
                        item['label'] as String,
                        item['icon'] as IconData,
                        width: itemWidth,
                        theme: theme,
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            // Explore pests and diseases section
            Text(
              'Explore pests and diseases',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Typical issues for many plants',
              style: textTheme.labelMedium?.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 7,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final items = [
                    {'image': 'assets/images/thrips.png', 'label': 'Thrips'},
                    {
                      'image': 'assets/images/black_spot.png',
                      'label': 'Black spot fungus',
                    },
                    {
                      'image': 'assets/images/powdery.png',
                      'label': 'Powder Mildew',
                    },
                    {'image': 'assets/images/fungus.png', 'label': 'Fungus'},
                    {
                      'image': 'assets/images/spider_mites.png',
                      'label': 'Spider mites',
                    },
                    {'image': 'assets/images/white.png', 'label': 'Whiteflies'},
                    {'image': 'assets/images/mealy.png', 'label': 'Mealy'},
                  ];
                  final item = items[index];
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => PremiumScreen()),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item['image']!,
                            width: 160,
                            height: 116,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['label']!,
                        style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: colorScheme.surface,
        selectedItemColor: theme.iconTheme.color,
        unselectedItemColor: theme.iconTheme.color?.withOpacity(0.6),
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.local_florist), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.grass), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }

  Widget _buildPartButton(
    String label,
    IconData icon, {
    required double width,
    required ThemeData theme,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(16),
              child: Icon(icon, color: theme.iconTheme.color, size: 40),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
