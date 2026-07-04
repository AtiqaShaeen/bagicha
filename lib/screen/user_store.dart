import 'package:cloud_firestore/cloud_firestore.dart';

class User {
  final String uid;
  final String name;
  final String email;

  User({required this.uid, required this.name, required this.email});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
    };
  }

  factory User.fromMap(String uid, Map<String, dynamic> map) {
    return User(
      uid: uid,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
    );
  }
}

class UserStore {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final CollectionReference _usersCollection = _firestore.collection('users');

  static Future<void> addUser(User user) async {
    await _usersCollection.doc(user.uid).set(user.toMap());
  }

  static Future<User?> getUserByUid(String uid) async {
    final doc = await _usersCollection.doc(uid).get();
    if (doc.exists) {
      return User.fromMap(uid, doc.data() as Map<String, dynamic>);
    }
    return null;
  }
}
