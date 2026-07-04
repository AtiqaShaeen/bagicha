import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'digital_garden.dart';
import 'home.dart';
import 'profile.dart';
import 'search.dart';
import 'plant_form_screen.dart';

class PlantDetailsScreen extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final DocumentSnapshot plantDoc;

  const PlantDetailsScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    required this.plantDoc,
  });

  @override
  Widget build(BuildContext context) {
    final data = plantDoc.data() as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text(data['name'] ?? 'Plant Details',style: TextStyle(color: Colors.white, fontSize: 20)),
        backgroundColor:  const Color.fromARGB(255, 154, 182, 136),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              Navigator.of(context).pop();
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PlantFormScreen(
                    userName: userName,
                    userEmail: userEmail,
                    userUid: userUid,
                    plantDoc: plantDoc,
                  ),
                ),
              );
            },
            tooltip: 'Edit Plant',
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(userUid)
                  .collection('plants')
                  .doc(plantDoc.id)
                  .delete();
              Navigator.of(context).pop();
            },
            tooltip: 'Delete Plant',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (data['imageUrl'] != null)
                Center(
                  child: Image.network(
                    data['imageUrl'],
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 20),
              Text(data['name'] ?? 'Plant Details', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              if (data['nickname']?.isNotEmpty ?? false)
                Text('Nickname: ${data['nickname']}', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 10),
              Text('Category: ${data['category'] ?? 'N/A'}'),
              Text('Placed at: ${data['placement'] ?? 'N/A'}'),
              Text('Sunlight: ${data['sunlight'] ?? 'N/A'}'),
              Text('Watering: ${data['wateringHabit'] ?? 'N/A'}'),
              Text('Planted on: ${data['plantationDate'] != null ? DateFormat.yMMMd().format((data['plantationDate'] as Timestamp).toDate()) : 'N/A'}'),
              const SizedBox(height: 10),
              Text('Notes: ${data['notes'] ?? 'None'}'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        backgroundColor: const Color(0xFFD5E5C2),
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.green[300],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => HomeScreen(
                  userName: userName,
                  userEmail: userEmail,
                  userUid: userUid,
                  selectedIndex: 0,
                ),
              ),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DigitalGardenScreen(
                  userName: userName,
                  userEmail: userEmail,
                  userUid: userUid,
                  selectedIndex: 3,
                ),
              ),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  userName: userName,
                  userEmail: userEmail,
                  userUid: userUid,
                  selectedIndex: 4,
                ),
              ),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => SearchScreen(
                  userName: userName,
                  userEmail: userEmail,
                  userUid: userUid,
                  selectedIndex: 2,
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
