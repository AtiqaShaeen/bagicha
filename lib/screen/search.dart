import 'package:flutter/material.dart';
import 'home.dart';
import 'profile.dart';
import 'digital_garden.dart';
import 'disease_detector.dart';

class SearchScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final int selectedIndex;

  const SearchScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.selectedIndex = 2,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with TickerProviderStateMixin {
  late int _selectedIndex;
  String _searchText = '';
  late AnimationController _animationController;
  List<bool> _itemsAnimated = [];

  final List<String> allPlants = [
    'Aloe Vera',
    'Basil',
    'Cactus',
    'Daisy',
    'Eucalyptus',
    'Fern',
    'Geranium',
    'Hibiscus',
    'Ivy',
    'Jasmine',
    'Kale',
    'Lavender',
    'Mint',
    'Orchid',
    'Palm',
    'Rose',
    'Sunflower',
    'Tulsi',
    'Tomato',
    'Zinnia',
  ];

  final List<Map<String, dynamic>> categories = [
    {'title': 'Recommended', 'icon': Icons.thumb_up_alt},
    {'title': 'Identify by Image', 'icon': Icons.camera_alt},
    {'title': 'Light meter', 'icon': Icons.wb_sunny},
    {'title': 'Flowering', 'image': 'assets/images/flowering.png'},
    {'title': 'Herbs', 'image': 'assets/images/herbs.png'},
    {'title': 'Foliage', 'image': 'assets/images/foliage.png'},
    {'title': 'Succulents', 'image': 'assets/images/succulents.png'},
    {'title': 'Vegetables', 'image': 'assets/images/vegetables.png'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;

    // Initialize animation controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Initialize animation states
    _itemsAnimated = List.filled(categories.length, false);

    // Start animations with delays
    _startStaggeredAnimations();
  }

  void _startStaggeredAnimations() {
    for (int i = 0; i < categories.length; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted && i < _itemsAnimated.length) {
          setState(() {
            _itemsAnimated[i] = true;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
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

  Widget _buildAnimatedCategoryItem(
    int index,
    Map<String, dynamic> item,
    ThemeData theme,
  ) {
    // Safety check for index bounds
    bool isAnimated =
        index < _itemsAnimated.length ? _itemsAnimated[index] : false;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutBack,
      transform: Matrix4.translationValues(0, isAnimated ? 0 : 50, 0),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 600),
        opacity: isAnimated ? 1.0 : 0.0,
        child: Column(
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: item['icon'] != null ? theme.cardColor : null,
                borderRadius: BorderRadius.circular(12),
                image:
                    item['image'] != null
                        ? DecorationImage(
                          image: AssetImage(item['image']),
                          fit: BoxFit.cover,
                        )
                        : null,
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child:
                  item['icon'] != null
                      ? Icon(item['icon'], color: theme.primaryColor, size: 30)
                      : null,
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                item['title'],
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final List<String> filteredPlants =
        _searchText.isEmpty
            ? []
            : allPlants
                .where(
                  (plant) =>
                      plant.toLowerCase().contains(_searchText.toLowerCase()),
                )
                .toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Find plant",
          style: TextStyle(
            color: theme.appBarTheme.foregroundColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: theme.appBarTheme.elevation,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search field with animation
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOut,
              transform: Matrix4.translationValues(0, 0, 0),
              child: TextField(
                onChanged: (val) => setState(() => _searchText = val),
                style: TextStyle(color: theme.colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: theme.inputDecorationTheme.hintStyle,
                  prefixIcon: Icon(
                    Icons.search,
                    color: theme.inputDecorationTheme.prefixIconColor,
                  ),
                  filled: theme.inputDecorationTheme.filled,
                  fillColor: theme.inputDecorationTheme.fillColor,
                  border: theme.inputDecorationTheme.border,
                  enabledBorder: theme.inputDecorationTheme.enabledBorder,
                  focusedBorder: theme.inputDecorationTheme.focusedBorder,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child:
                  _searchText.isEmpty
                      ? GridView.count(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        children:
                            categories
                                .asMap()
                                .entries
                                .map(
                                  (entry) => _buildAnimatedCategoryItem(
                                    entry.key,
                                    entry.value,
                                    theme,
                                  ),
                                )
                                .toList(),
                      )
                      : ListView(
                        children: [
                          Text(
                            "Suggestions",
                            style: theme.textTheme.titleSmall,
                          ),
                          ...filteredPlants.map(
                            (plant) => ListTile(
                              title: Text(
                                plant,
                                style: TextStyle(
                                  color: theme.listTileTheme.textColor,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Recommended",
                            style: theme.textTheme.titleSmall,
                          ),
                          ...filteredPlants
                              .take(3)
                              .map(
                                (plant) => Card(
                                  color: theme.cardColor,
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.local_florist,
                                      color: theme.listTileTheme.iconColor,
                                    ),
                                    title: Text(
                                      plant,
                                      style: TextStyle(
                                        color: theme.listTileTheme.textColor,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "Good for home gardens",
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ),
                                ),
                              ),
                        ],
                      ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor:
            isDark ? theme.scaffoldBackgroundColor : const Color(0xFFD5E5C2),
        selectedItemColor: theme.primaryColor,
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
}
