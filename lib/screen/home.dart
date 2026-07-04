import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'search.dart';
import 'profile.dart';
import 'digital_garden.dart';
import 'reminders.dart';
import 'disease_detector.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final int selectedIndex;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.selectedIndex = 0,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _currentIndex;
  final PageController _calendarController = PageController();
  final PageController _imageController = PageController();
  final List<String> plantImages = [
    'assets/images/10.png',
    'assets/images/11.png',
    'assets/images/12.png',
  ];

  int _selectedImage = 0;
  int _calendarPage = 0;
  String _currentMonth = DateFormat('MMM yyyy').format(DateTime.now());

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.selectedIndex;

    // Auto-scroll images every 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      _autoScrollImages();
    });
  }

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (_) => DiseaseDetectorScreen(
                userName: widget.userName,
                userEmail: widget.userEmail,
                userUid: widget.userUid,
                selectedIndex: 1,
              ),
        ),
      );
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

  void _autoScrollImages() {
    if (!mounted) return;
    int nextPage = (_imageController.page?.round() ?? 0) + 1;
    if (nextPage >= plantImages.length) {
      nextPage = 0;
    }
    _imageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    Future.delayed(const Duration(seconds: 5), () {
      _autoScrollImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      drawer: Drawer(
        backgroundColor: theme.cardColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: theme.appBarTheme.backgroundColor,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Bagicha will assist you ..',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: theme.appBarTheme.foregroundColor,
                    ),
                  ),
                ),
              ),
            ),
            _buildDrawerTile(
              context,
              icon: Icons.opacity,
              title: 'How to water?',
              subtitle: 'PLANT CARE',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/watering');
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.grass,
              title: 'How to fertilize?',
              subtitle: 'PLANT CARE',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/fertilizer');
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.cloud,
              title: 'How to mist?',
              subtitle: 'PLANT CARE',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/misting');
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.cleaning_services,
              title: 'How to clean?',
              subtitle: 'PLANT CARE',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/cleaning');
              },
            ),
            _buildDrawerTile(
              context,
              icon: Icons.recycling,
              title: 'How to repot?',
              subtitle: 'PLANT CARE',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/repotting');
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: Icon(
                  Icons.menu,
                  color: theme.appBarTheme.foregroundColor,
                  size: 28,
                ),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
        ),
        title: Text(
          _currentMonth,
          style: TextStyle(
            color: theme.appBarTheme.foregroundColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Image.asset('assets/images/logo.png', height: 40),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color:
                  isDark
                      ? theme.cardColor.withOpacity(0.3)
                      : const Color(0xFFE4EAD3),
              height: 80,
              child: PageView.builder(
                controller: _calendarController,
                onPageChanged: (pageIndex) {
                  setState(() {
                    _calendarPage = pageIndex;
                    final focusedDate = DateTime.now().add(
                      Duration(days: pageIndex * 7),
                    );
                    _currentMonth = DateFormat('MMM yyyy').format(focusedDate);
                  });
                },
                itemBuilder: (context, pageIndex) {
                  final weekStart = DateTime.now().add(
                    Duration(days: pageIndex * 7),
                  );
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(7, (index) {
                      final day = weekStart.add(Duration(days: index));
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            DateFormat.E().format(day),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                          Text(
                            '${day.day}',
                            style: TextStyle(
                              color: theme.textTheme.bodyMedium?.color,
                            ),
                          ),
                        ],
                      );
                    }),
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              height: 150,
              child: PageView.builder(
                controller: _imageController,
                onPageChanged:
                    (index) => setState(() => _selectedImage = index),
                itemBuilder: (context, index) {
                  final imagePath = plantImages[index % plantImages.length];
                  return GestureDetector(
                    onTap: () {
                      switch (index % plantImages.length) {
                        case 0:
                          Navigator.pushNamed(context, '/sunlight');
                          break;
                        case 1:
                          Navigator.pushNamed(context, '/temperature');
                          break;
                        case 2:
                          Navigator.pushNamed(context, '/hardiness');
                          break;
                      }
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(imagePath, fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _infoCard(
                      context,
                      icon: Icons.local_florist,
                      title: "Plant health: Good",
                      subtitle: "Water plants tomorrow",
                      trailing: "Suggest plants",
                      image: Image.asset(
                        "assets/images/13.png",
                        height: screenHeight * 0.15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    RemindersScreen(userUid: widget.userUid),
                          ),
                        );
                      },
                      child: _infoCard(
                        context,
                        icon: Icons.notifications,
                        title: "Care reminders",
                        subtitle: "Next task: Fertilize in 3 days",
                        trailing: "My plants",
                        image: Image.asset(
                          "assets/images/15.png",
                          height: screenHeight * 0.15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/premium');
                      },
                      child: _infoCard(
                        context,
                        icon: Icons.healing,
                        title: "Disease detector",
                        subtitle: "Identify and treat",
                        trailing: "Get Doctor",
                        image: Image.asset(
                          "assets/images/16.png",
                          height: screenHeight * 0.15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isDark ? theme.cardColor : const Color(0xFFD5E5C2),
        selectedItemColor: theme.primaryColor,
        unselectedItemColor: theme.iconTheme.color?.withOpacity(0.6),
        currentIndex: _currentIndex,
        onTap: _onNavTap,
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

  Widget _buildDrawerTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.primaryColor,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: theme.textTheme.bodyLarge?.color,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: theme.textTheme.bodyMedium?.color),
      ),
      onTap: onTap,
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String trailing,
    required Widget image,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? theme.cardColor : const Color(0xFFD6F5C7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? theme.colorScheme.outline : Colors.green.shade100,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: theme.iconTheme.color),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(color: theme.textTheme.bodyMedium?.color),
                ),
                if (trailing.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      trailing,
                      style: TextStyle(color: theme.primaryColor),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ClipRRect(borderRadius: BorderRadius.circular(12), child: image),
        ],
      ),
    );
  }
}
