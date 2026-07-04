import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home.dart';
import 'profile.dart';
import 'search.dart';
import 'disease_detector.dart';
import 'plant_form_screen.dart';
import 'plant_details_screen.dart';

class DigitalGardenScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final int selectedIndex;
  final String? highlightedPlantId;

  const DigitalGardenScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.selectedIndex = 3,
    this.highlightedPlantId,
  });

  @override
  State<DigitalGardenScreen> createState() => _DigitalGardenScreenState();
}

class _DigitalGardenScreenState extends State<DigitalGardenScreen> {
  late int _selectedIndex;
  late final CollectionReference plantsCollection;
  final ScrollController _scrollController = ScrollController();
  int? _highlightedPlantIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    plantsCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userUid)
        .collection('plants');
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
                highlightedPlantId: widget.highlightedPlantId,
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
    }
  }

  void _showPlantDetails(DocumentSnapshot plantDoc) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder:
            (context) => PlantDetailsScreen(
              userName: widget.userName,
              userEmail: widget.userEmail,
              userUid: widget.userUid,
              plantDoc: plantDoc,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return WillPopScope(
      onWillPop: () async {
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
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Digital Garden',
            style: TextStyle(
              color: theme.appBarTheme.foregroundColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: theme.appBarTheme.backgroundColor,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder:
                    (_) => PlantFormScreen(
                      userName: widget.userName,
                      userEmail: widget.userEmail,
                      userUid: widget.userUid,
                    ),
              ),
            );
          },
          backgroundColor: theme.cardColor,
          tooltip: 'Add Plant',
          child: Icon(Icons.add, color: theme.primaryColor),
        ),
        body: Container(
          decoration: BoxDecoration(
            // Remove the background image to use theme colors instead
            color: theme.scaffoldBackgroundColor,
          ),
          child: StreamBuilder<QuerySnapshot>(
            stream:
                plantsCollection
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error loading plants',
                    style: theme.textTheme.bodyLarge,
                  ),
                );
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: theme.primaryColor),
                );
              }
              final plants = snapshot.data?.docs ?? [];
              if (plants.isEmpty) {
                return Center(
                  child: Text(
                    'No plants added yet. Tap + to add.',
                    style: theme.textTheme.bodyLarge,
                  ),
                );
              }
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (widget.highlightedPlantId != null) {
                  final index = plants.indexWhere(
                    (plantDoc) => plantDoc.id == widget.highlightedPlantId,
                  );
                  if (index != -1 && index != _highlightedPlantIndex) {
                    _highlightedPlantIndex = index;
                    final row = index ~/ 3;
                    final scrollOffset =
                        row * 200.0; // Approximate height of each row
                    _scrollController.animateTo(
                      scrollOffset,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                }
              });

              return GridView.count(
                controller: _scrollController,
                crossAxisCount: 3,
                padding: const EdgeInsets.all(8),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children:
                    plants.asMap().entries.map((entry) {
                      final index = entry.key;
                      final plantDoc = entry.value;
                      final plantData = plantDoc.data() as Map<String, dynamic>;
                      final imageUrl = plantData['imageUrl'] as String?;
                      final plantName = plantData['name'] ?? '';
                      final isHighlighted =
                          plantDoc.id == widget.highlightedPlantId;
                      return GestureDetector(
                        onTap: () => _showPlantDetails(plantDoc),
                        child: Card(
                          color: theme.cardColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side:
                                isHighlighted
                                    ? BorderSide(
                                      color: theme.primaryColor,
                                      width: 3,
                                    )
                                    : BorderSide.none,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child:
                                    imageUrl != null && imageUrl.isNotEmpty
                                        ? ClipRRect(
                                          borderRadius:
                                              const BorderRadius.vertical(
                                                top: Radius.circular(12),
                                              ),
                                          child: Image.network(
                                            imageUrl,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                        : Container(
                                          decoration: BoxDecoration(
                                            color: theme.primaryColor,
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(12),
                                                ),
                                          ),
                                          child: Icon(
                                            Icons.local_florist,
                                            color:
                                                theme
                                                    .appBarTheme
                                                    .foregroundColor,
                                            size: 60,
                                          ),
                                        ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: theme.cardColor,
                                  borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  plantName,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              );
            },
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          backgroundColor:
              isDark
                  ? theme.scaffoldBackgroundColor
                  : const Color(
                    0xFFD5E5C2,
                  ), // Keep the light green for light mode
          selectedItemColor: theme.primaryColor,
          unselectedItemColor: theme.iconTheme.color?.withOpacity(0.6),
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed, // Ensures all tabs are visible
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.local_florist), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.grass), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
          ],
        ),
      ),
    );
  }
}
