import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'add_reminder.dart';
import 'plant_details_screen.dart';

class ReminderDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> reminderData;
  final String plantId;
  final String userUid;
  final String userName;
  final String userEmail;

  const ReminderDetailsScreen({
    Key? key,
    required this.reminderData,
    required this.plantId,
    required this.userUid,
    required this.userName,
    required this.userEmail,
  }) : super(key: key);

  @override
  State<ReminderDetailsScreen> createState() => _ReminderDetailsScreenState();
}

class _ReminderDetailsScreenState extends State<ReminderDetailsScreen> {
  bool _isDeleting = false;

  Future<void> _deleteReminder() async {
    setState(() {
      _isDeleting = true;
    });
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userUid)
          .collection('plants')
          .doc(widget.plantId)
          .collection('reminders')
          .doc(widget.reminderData['id'])
          .delete();

      if (mounted) {
        Navigator.of(context).pop(true); // Indicate deletion to previous screen
      }
    } catch (e) {
      setState(() {
        _isDeleting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete reminder: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _navigateToEditReminder() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddReminderScreen(
          userUid: widget.userUid,
          userName: widget.userName,
          userEmail: widget.userEmail,
          reminderData: widget.reminderData, // Pass existing reminder data for editing
        ),
      ),
    );
    if (result == true) {
      // If edited, pop back with true to refresh reminders list
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    }
  }

  void _navigateToPlantDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlantDetailsScreen(
          userUid: widget.userUid,
          userName: widget.userName,
          userEmail: widget.userEmail,
          plantDoc: widget.reminderData['plantDoc'], // Assuming plantDoc is passed in reminderData
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reminderType = widget.reminderData['reminderType'] ?? 'Unknown';
    final plantName = widget.reminderData['plantName'] ?? 'Unknown Plant';
    final Timestamp timestamp = widget.reminderData['dateTime'];
    final dateTime = timestamp.toDate();
    final formattedDate = DateFormat.yMMMd().add_jm().format(dateTime);
    final notes = widget.reminderData['notes'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder Details',style: TextStyle(color: Colors.white, fontSize: 20)),
        backgroundColor:  const Color.fromARGB(255, 154, 182, 136),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Reminder',
            onPressed: _navigateToEditReminder,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Delete Reminder',
            onPressed: _isDeleting ? null : () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Confirm Delete'),
                  content: const Text('Are you sure you want to delete this reminder?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _deleteReminder();
                      },
                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _isDeleting
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$reminderType for $plantName',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 20, color: Colors.green),
                      const SizedBox(width: 8),
                      Text(
                        formattedDate,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (notes.isNotEmpty) ...[
                    const Text(
                      'Notes:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      notes,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                  ],
                  ElevatedButton.icon(
                    onPressed: _navigateToPlantDetails,
                    icon: const Icon(Icons.local_florist),
                    label: const Text('View Plant Details'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
