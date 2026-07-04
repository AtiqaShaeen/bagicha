import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
// Removed permission_handler import due to package not found
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'reminders.dart';
import 'home.dart';
import 'search.dart';
import 'digital_garden.dart';
import 'profile.dart';

class AddReminderScreen extends StatefulWidget {
  final String userUid;
  final String userName;
  final String userEmail;
  final Map<String, dynamic>? reminderData; // Optional reminder data for editing

  const AddReminderScreen({
    Key? key,
    required this.userUid,
    this.userName = '',
    this.userEmail = '',
    this.reminderData,
    // this.selectedIndex = 0,
  }) : super(key: key);

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  String? _selectedPlantId;
  String? _selectedPlantName;
  final TextEditingController _reminderTypeController = TextEditingController();
  final TextEditingController _frequencyController = TextEditingController();

  List<DateTime?> _selectedDateTimes = [];

  bool _loadingPlants = true;
  List<Map<String, dynamic>> _plants = [];

  bool _notificationsEnabled = false;

  String? _reminderDocId; // Store existing reminder document ID for editing

  String? _selectedReminderType;
  bool _isCustomReminderType = false;

  @override
  void initState() {
    super.initState();
    _initializeTimeZone();
    _initializeNotification();
    _requestPermissions();
    _fetchPlantList();
    _frequencyController.addListener(_updateDateTimeSlots);

    // Initialize form fields if editing existing reminder
    if (widget.reminderData != null) {
      final data = widget.reminderData!;
      _reminderDocId = data['id']; // Store document ID
      _selectedPlantId = data['plantId'];
      _selectedPlantName = data['plantName'];

      // Determine if reminderType is one of predefined or custom
      final predefinedTypes = ['Watering', 'Fertilizer', 'Harvest', 'Other'];
      if (data['reminderType'] != null && predefinedTypes.contains(data['reminderType'])) {
        _selectedReminderType = data['reminderType'];
        _isCustomReminderType = false;
      } else {
        _selectedReminderType = 'Other';
        _isCustomReminderType = true;
        _reminderTypeController.text = data['reminderType'] ?? '';
      }

      _frequencyController.text = (data['frequency'] ?? '').toString();

      // Initialize _selectedDateTimes from reminderData dateTime(s)
      // Assuming reminderData contains a list of dateTimes or a single dateTime
      if (data['dateTime'] is List) {
        _selectedDateTimes = (data['dateTime'] as List)
            .map<DateTime?>((dt) => dt is Timestamp ? dt.toDate() : dt as DateTime?)
            .toList();
      } else if (data['dateTime'] != null) {
        if (data['dateTime'] is Timestamp) {
          _selectedDateTimes = [data['dateTime'].toDate()];
        } else if (data['dateTime'] is DateTime) {
          _selectedDateTimes = [data['dateTime']];
        }
      }
    }

    _configureFirebaseMessaging();
  }

  Future<void> _initializeTimeZone() async {
    tz.initializeTimeZones();
  }

  Future<void> _initializeNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Create Android notification channel with app theme colors
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'reminder_channel',
      'Reminders',
      description: 'Channel for plant care reminders',
      importance: Importance.high,
      enableLights: true,
      enableVibration: true,
      playSound: true,
      ledColor: Color(0xFF89A278), // app green color
    );

    final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
        _flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(channel);
  }

  Future<void> _requestPermissions() async {
    // Request notification permissions for iOS
    final messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    setState(() {
      _notificationsEnabled = settings.authorizationStatus == AuthorizationStatus.authorized;
    });

    // Check and request exact alarm permission on Android 12+
    await _checkAndRequestExactAlarmPermission();
  }

  static const MethodChannel _platform = MethodChannel('com.bagicha/exact_alarm');

  Future<void> _checkAndRequestExactAlarmPermission() async {
    try {
      final bool? granted = await _platform.invokeMethod('checkAndRequestExactAlarmPermission');
      if (granted == true) {
        print('Exact alarm permission granted');
      } else {
        print('Exact alarm permission denied or not granted');
      }
    } on PlatformException catch (e) {
      print('Failed to check/request exact alarm permission: ${e.message}');
    }
  }

  void _configureFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        _flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              'reminder_channel',
              'Reminders',
              channelDescription: 'Channel for plant care reminders',
              importance: Importance.high,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
            ),
          ),
        );
      }
    });
  }

  Future<void> _fetchPlantList() async {
    final snapshot = await _firestore
        .collection('users')
        .doc(widget.userUid)
        .collection('plants')
        .get();
    final plants = snapshot.docs
        .map((doc) => {'id': doc.id, 'name': doc.data()['name'] ?? 'Unnamed'})
        .toList();
    setState(() {
      _plants = plants;
      _loadingPlants = false;
    });
  }

  void _updateDateTimeSlots() {
    final frequency = int.tryParse(_frequencyController.text) ?? 0;
    if (frequency > 0) {
      setState(() {
        if (_selectedDateTimes.length < frequency) {
          _selectedDateTimes.addAll(List<DateTime?>.filled(frequency - _selectedDateTimes.length, null));
        } else if (_selectedDateTimes.length > frequency) {
          _selectedDateTimes = _selectedDateTimes.sublist(0, frequency);
        }
      });
    } else {
      setState(() {
        _selectedDateTimes = [];
      });
    }
  }

  Future<void> _scheduleNotification(DateTime dateTime, String reminderType, String plantName) async {
    final androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Channel for plant care reminders',
      importance: Importance.high,
      priority: Priority.high,
      enableVibration: true,
      playSound: true,
      ledColor: Color(0xFF89A278), // app green color
      ledOnMs: 1000,
      ledOffMs: 500,
      icon: '@mipmap/ic_launcher',
    );
    final notificationDetails = NotificationDetails(android: androidDetails);

    tz.TZDateTime scheduledDate = tz.TZDateTime.from(dateTime, tz.local);
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = now.add(const Duration(minutes: 1));
    }

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      dateTime.millisecondsSinceEpoch ~/ 1000,
      'Plant Care Reminder',
      '$reminderType for $plantName',
      scheduledDate,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  Future<void> _pickDateTime(int index) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;

    final dateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    setState(() {
      _selectedDateTimes[index] = dateTime;
    });
  }

  Future<void> _saveReminder() async {
    final reminderType = (_selectedReminderType != null && _selectedReminderType != 'Other')
        ? _selectedReminderType!
        : _reminderTypeController.text.trim();

    if (_selectedPlantId == null ||
        reminderType.isEmpty ||
        _frequencyController.text.isEmpty ||
        _selectedDateTimes.isEmpty ||
        _selectedDateTimes.any((dt) => dt == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields and select date/time for all slots')),
      );
      return;
    }

    final frequency = int.tryParse(_frequencyController.text);
    if (frequency == null || frequency <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid frequency')),
      );
      return;
    }

    try {
      final plantRemindersCollection = _firestore
          .collection('users')
          .doc(widget.userUid)
          .collection('plants')
          .doc(_selectedPlantId)
          .collection('reminders');

      if (_reminderDocId != null) {
        // Update existing reminder document with first dateTime only
        final docRef = plantRemindersCollection.doc(_reminderDocId);
        await docRef.update({
          'reminderType': reminderType,
          'frequency': frequency,
          'dateTime': _selectedDateTimes.isNotEmpty ? _selectedDateTimes[0] : null,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        await _scheduleNotification(_selectedDateTimes[0]!, reminderType, _selectedPlantName ?? '');
      } else {
        // Create new reminder documents for each dateTime
        final batch = _firestore.batch();
        for (final dateTime in _selectedDateTimes) {
          final docRef = plantRemindersCollection.doc();
          batch.set(docRef, {
            'reminderType': reminderType,
            'frequency': frequency,
            'dateTime': dateTime,
            'createdAt': FieldValue.serverTimestamp(),
          });
          await _scheduleNotification(dateTime!, reminderType, _selectedPlantName ?? '');
        }
        await batch.commit();
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => RemindersScreen(userUid: widget.userUid),
          ),
        );
      }
    } catch (e) {
      print('Failed to save reminder: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save reminder: $e')),
      );
    }
  }

  @override
  void dispose() {
    _reminderTypeController.dispose();
    _frequencyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD5E5C2),
      appBar: AppBar(
        title: const Text('Add Reminder'),
        backgroundColor: const Color(0xFF89A278),
      ),
      body: _loadingPlants
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select Plant',
                        labelStyle: TextStyle(color: Colors.green[700]),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.green[700]!),
                        ),
                      ),
                      items: _plants
                          .map((plant) => DropdownMenuItem<String>(
                                value: plant['id'],
                                child: Text(plant['name']),
                              ))
                          .toList(),
                      value: _selectedPlantId,
                      onChanged: (value) {
                        setState(() {
                          _selectedPlantId = value;
                          _selectedPlantName = _plants.firstWhere((plant) => plant['id'] == value)['name'];
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Reminder Type',
                        labelStyle: TextStyle(color: Colors.green[700]),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.green[700]!),
                        ),
                      ),
                      value: _selectedReminderType,
                      items: const [
                        DropdownMenuItem(value: 'Watering', child: Text('Watering (daily)')),
                        DropdownMenuItem(value: 'Fertilizer', child: Text('Fertilizer (every 3 days)')),
                        DropdownMenuItem(value: 'Harvest', child: Text('Harvest')),
                        DropdownMenuItem(value: 'Other', child: Text('Other')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedReminderType = value;
                          if (value == 'Watering') {
                            _frequencyController.text = '1';
                          } else if (value == 'Fertilizer') {
                            _frequencyController.text = '1';
                          } else {
                            _frequencyController.text = '';
                          }
                          _isCustomReminderType = (value == 'Other');
                          _selectedDateTimes = [];
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    if (!_isCustomReminderType && (_selectedReminderType == 'Watering' || _selectedReminderType == 'Fertilizer'))
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Select Time'),
                          const SizedBox(height: 10),
                          if (_selectedDateTimes.isEmpty)
                            ElevatedButton(
                              onPressed: () async {
                                final now = DateTime.now();
                                final time = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.fromDateTime(now),
                                );
                                if (time != null) {
                                  final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
                                  setState(() {
                                    _selectedDateTimes = [dateTime];
                                  });
                                }
                              },
                              child: const Text('Select Time'),
                            )
                          else
                            ListTile(
                              title: Text(
                                '${_selectedDateTimes[0]!.hour.toString().padLeft(2, '0')}:${_selectedDateTimes[0]!.minute.toString().padLeft(2, '0')}',
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.calendar_today, color: Colors.green),
                                onPressed: () async {
                                  final now = DateTime.now();
                                  final time = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.fromDateTime(_selectedDateTimes[0]!),
                                  );
                                  if (time != null) {
                                    final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
                                    setState(() {
                                      _selectedDateTimes[0] = dateTime;
                                    });
                                  }
                                },
                              ),
                            ),
                        ],
                      )
                    else ...[
                      TextFormField(
                        controller: _frequencyController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Reminder Frequency (number of reminders)',
                          labelStyle: TextStyle(color: Colors.green[700]),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.green[700]!),
                          ),
                        ),
                        onChanged: (val) {
                          _updateDateTimeSlots();
                        },
                      ),
                      const SizedBox(height: 20),
                      if (_selectedDateTimes.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(_selectedDateTimes.length, (index) {
                            final dt = _selectedDateTimes[index];
                            return ListTile(
                              title: Text(
                                dt == null
                                    ? 'Select date & time'
                                    : '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}',
                              ),
                              trailing: IconButton(
                                icon: Icon(Icons.calendar_today, color: Colors.green[700]),
                                onPressed: () => _pickDateTime(index),
                              ),
                            );
                          }),
                        ),
                    ],
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _saveReminder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Save Reminder'),
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFD5E5C2),
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.green[300],
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => HomeScreen(
                  userUid: widget.userUid,
                  userName: widget.userName,
                  userEmail: widget.userEmail,
                ),
              ),
            );
          } else if (index == 1) {
            // Current screen
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => SearchScreen(
                  userUid: widget.userUid,
                  userName: widget.userName,
                  userEmail: widget.userEmail,
                ),
              ),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DigitalGardenScreen(
                  userUid: widget.userUid,
                  userName: widget.userName,
                  userEmail: widget.userEmail,
                ),
              ),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  userUid: widget.userUid,
                  userName: widget.userName,
                  userEmail: widget.userEmail,
                ),
              ),
            );
          }
        },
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
