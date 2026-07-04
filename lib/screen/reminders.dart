import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_reminder.dart';
import 'home.dart';
import 'search.dart';
import 'digital_garden.dart';
import 'profile.dart';
import 'reminder_details.dart';

class RemindersScreen extends StatefulWidget {
  final String userUid;
  final String userName;
  final String userEmail;
  final int selectedIndex;

  const RemindersScreen({
    Key? key,
    required this.userUid,
    this.userName = '',
    this.userEmail = '',
    this.selectedIndex = 0,
  }) : super(key: key);

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late int _currentIndex;

  List<Map<String, dynamic>> reminders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.selectedIndex;
    _fetchReminders();
  }

  Future<void> _fetchReminders() async {
    setState(() {
      isLoading = true;
      reminders.clear();
    });
    try {
      final plantsSnapshot = await _firestore
          .collection('users')
          .doc(widget.userUid)
          .collection('plants')
          .get();

      for (final plantDoc in plantsSnapshot.docs) {
        final plantId = plantDoc.id;
        final plantName = plantDoc.data()['name'] ?? 'Unnamed Plant';

        final remindersSnapshot = await _firestore
            .collection('users')
            .doc(widget.userUid)
            .collection('plants')
            .doc(plantId)
            .collection('reminders')
            .get();

        for (final reminderDoc in remindersSnapshot.docs) {
          final data = reminderDoc.data();
          data['plantName'] = plantName;
          data['id'] = reminderDoc.id;
          data['plantId'] = plantId;
          data['plantDoc'] = plantDoc;
          reminders.add(data);
        }
      }

      reminders.sort((a, b) {
        final aDate = (a['dateTime'] as Timestamp).toDate();
        final bDate = (b['dateTime'] as Timestamp).toDate();
        return aDate.compareTo(bDate);
      });
    } catch (e) {
      print('Error fetching reminders: $e');
    }
    setState(() {
      isLoading = false;
    });
  }

  void _navigateToReminderDetails(Map<String, dynamic> reminder) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReminderDetailsScreen(
          reminderData: reminder,
          plantId: reminder['plantId'],
          userUid: widget.userUid,
          userName: widget.userName,
          userEmail: widget.userEmail,
        ),
      ),
    );
    if (result == true) {
      _fetchReminders();
    }
  }

  void _onNavTap(int index) {
    // if (index == _currentIndex) return;
    // setState(() => _currentIndex = index);
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            userName: widget.userName,
            userEmail: widget.userEmail,
            userUid: widget.userUid,
            selectedIndex: 0, // Keep reminders tab selected on home screen
          ),
        ),
      );
    } else if (index == 1) {
      // Current screen: Reminders
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SearchScreen(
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
          builder: (_) => DigitalGardenScreen(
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
          builder: (_) => ProfileScreen(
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
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 179, 202, 156),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  color: const Color(0xFF89A278),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'My Reminders',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      Icon(Icons.notifications, color: Colors.white),
                    ],
                  ),
                ),
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : reminders.isEmpty
                          ? const Center(child: Text('No reminders found'))
                          : ListView.builder(
                              itemCount: reminders.length,
                              itemBuilder: (context, index) {
                                final data = reminders[index];
                                final plantName = data['plantName'] ?? 'Unknown Plant';
                                final reminderType = data['reminderType'] ?? 'Unknown Type';
                                final dateTime = (data['dateTime'] as Timestamp).toDate();
                                final formattedDate =
                                    '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';

                                return Card(
                                  color: const Color(0xFFD6F5C7),
                                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: BorderSide(color: Colors.green.shade100),
                                  ),
                                  child: ListTile(
                                    leading: Icon(Icons.notifications, color: Colors.green[800]),
                                    title: Text(
                                      '$reminderType for $plantName',
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    subtitle: Text('Scheduled at: $formattedDate'),
                                    onTap: () {
                                      _navigateToReminderDetails(data);
                                    },
                                  ),
                                );
                              },
                            )
                    ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddReminderScreen(userUid: widget.userUid),
            ),
          );
          if (result == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Reminder added successfully')),
            );
          }
        },
        backgroundColor: const Color(0xFF89A278),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFD5E5C2),
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.green[300],
        currentIndex: _currentIndex,
        onTap: _onNavTap,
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
