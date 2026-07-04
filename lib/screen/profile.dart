import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../app_theme.dart'; // Import your theme controller
import 'login.dart';
import 'home.dart';
import 'search.dart';
import 'digital_garden.dart';
import 'disease_detector.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final int selectedIndex;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.selectedIndex = 4,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late int _selectedIndex;

  bool _pushNotifications = true;
  bool _promoNotifications = false;
  File? _profileImage;
  String? _profileImagePath;
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    _requestPermissions();
    _loadProfileImage();
  }

  Future<void> _requestPermissions() async {
    // Request runtime permissions for camera and storage
    try {
      final cameraStatus = await Permission.camera.request();
      final storageStatus = await Permission.storage.request();

      if (cameraStatus.isDenied || storageStatus.isDenied) {
        _showSnackBar('Camera and storage permissions are required.', true);
      }
    } catch (e) {
      _showSnackBar('Failed to request permissions: $e', true);
    }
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

  Widget buildListItem(
    IconData icon,
    String text, {
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).listTileTheme.iconColor),
      title: Text(
        text,
        style:
            Theme.of(context).listTileTheme.textColor != null
                ? Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).listTileTheme.textColor,
                )
                : Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _showImagePickerOptions() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Theme.of(context).cardColor,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Profile Picture',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCompactImageOption(
                      icon: Icons.camera_alt,
                      label: 'Camera',
                      onTap: () {
                        Navigator.pop(context);
                        _takePhotoWithConfirmation();
                      },
                    ),
                    _buildCompactImageOption(
                      icon: Icons.photo_library,
                      label: 'Gallery',
                      onTap: () {
                        Navigator.pop(context);
                        _pickImageFromGallery();
                      },
                    ),
                    if (_profileImage != null || _profileImageUrl != null)
                      _buildCompactImageOption(
                        icon: Icons.delete_outline,
                        label: 'Remove',
                        onTap: () {
                          Navigator.pop(context);
                          _removeProfileImage();
                        },
                        isDestructive: true,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompactImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color:
                  isDestructive
                      ? (isDark
                          ? Colors.red.shade900.withOpacity(0.3)
                          : Colors.red.shade50)
                      : Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color:
                    isDestructive
                        ? (isDark ? Colors.red.shade700 : Colors.red.shade200)
                        : Theme.of(context).primaryColor.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color:
                  isDestructive
                      ? (isDark ? Colors.red.shade400 : Colors.red.shade600)
                      : Theme.of(context).primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color:
                  isDestructive
                      ? (isDark ? Colors.red.shade400 : Colors.red.shade600)
                      : Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _takePhotoWithConfirmation() async {
    try {
      final picker = ImagePicker();

      XFile? pickedFile;
      bool shouldRetake = true;

      while (shouldRetake) {
        pickedFile = await picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 800,
          maxHeight: 800,
          imageQuality: 85,
        );

        if (pickedFile == null) {
          return;
        }

        shouldRetake = await _showImageConfirmationDialog(pickedFile.path);
      }

      if (pickedFile != null) {
        await _saveProfileImage(pickedFile.path);
        _showSnackBar('Profile picture updated successfully!', false);
      }
    } catch (e) {
      _showSnackBar('Failed to take photo. Please try again.', true);
    }
  }

  Future<bool> _showImageConfirmationDialog(String imagePath) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: Theme.of(context).cardColor,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Confirm Photo',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(60),
                        border: Border.all(
                          color: Theme.of(context).dividerColor,
                          width: 2,
                        ),
                        image: DecorationImage(
                          image: FileImage(File(imagePath)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                          ),
                          child: Text(
                            'Retake',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('Set as Profile'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ) ??
        true;
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        await _saveProfileImage(pickedFile.path);
        _showSnackBar('Profile picture updated successfully!', false);
      }
    } catch (e) {
      _showSnackBar('Failed to select image. Please try again.', true);
    }
  }

  Future<void> _saveProfileImage(String sourcePath) async {
    try {
      final File file = File(sourcePath);
      final storageRef = FirebaseStorage.instance.ref().child(
        'profile_images/${widget.userUid}.jpg',
      );
      final uploadTask = storageRef.putFile(file);

      final snapshot = await uploadTask.whenComplete(() {});
      final downloadUrl = await snapshot.ref.getDownloadURL();

      final userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userUid);
      await userDoc.set({
        'userName': widget.userName,
        'userEmail': widget.userEmail,
        'profileImageUrl': downloadUrl,
      }, SetOptions(merge: true));

      setState(() {
        _profileImageUrl = downloadUrl;
        _profileImage = null;
        _profileImagePath = null;
      });

      _showSnackBar('Profile picture updated successfully!', false);
    } catch (e) {
      _showSnackBar('Failed to save profile picture. Please try again.', true);
    }
  }

  Future<void> _removeProfileImage() async {
    try {
      // Remove from Firebase Storage
      if (_profileImageUrl != null) {
        try {
          final storageRef = FirebaseStorage.instance.ref().child(
            'profile_images/${widget.userUid}.jpg',
          );
          await storageRef.delete();
        } catch (e) {
          // Handle case where file doesn't exist in storage
        }

        // Remove from Firestore
        final userDoc = FirebaseFirestore.instance
            .collection('users')
            .doc(widget.userUid);
        await userDoc.update({'profileImageUrl': FieldValue.delete()});
      }

      // Remove local file if exists
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (_profileImagePath != null &&
          await File(_profileImagePath!).exists()) {
        imageCache.evict(FileImage(File(_profileImagePath!)));
        await File(_profileImagePath!).delete();
      }
      await prefs.remove('profile_image_path');

      setState(() {
        _profileImage = null;
        _profileImagePath = null;
        _profileImageUrl = null;
      });

      imageCache.clear();
      _showSnackBar('Profile picture removed successfully!', false);
    } catch (e) {
      _showSnackBar(
        'Failed to remove profile picture. Please try again.',
        true,
      );
    }
  }

  void _showSnackBar(String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor:
            isError
                ? (Theme.of(context).brightness == Brightness.dark
                    ? Colors.red.shade800
                    : Colors.red.shade600)
                : Theme.of(context).primaryColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _loadProfileImage() async {
    try {
      final userDoc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(widget.userUid)
              .get();
      if (userDoc.exists) {
        final data = userDoc.data();
        final imageUrl = data?['profileImageUrl'] as String?;
        if (imageUrl != null && imageUrl.isNotEmpty) {
          setState(() {
            _profileImageUrl = imageUrl;
            _profileImage = null;
            _profileImagePath = null;
          });
          return;
        }
      }

      SharedPreferences prefs = await SharedPreferences.getInstance();
      final path = prefs.getString('profile_image_path');
      if (path != null && File(path).existsSync()) {
        setState(() {
          _profileImage = File(path);
          _profileImagePath = path;
        });
      }
    } catch (e) {
      // Handle error silently for loading
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppThemeController>(
      builder: (context, themeController, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(
              'Account',
              style: TextStyle(
                color: Theme.of(context).appBarTheme.foregroundColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: Theme.of(context).appBarTheme.elevation ?? 0,
            automaticallyImplyLeading: false,
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              children: [
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Theme.of(
                                  context,
                                ).primaryColor.withOpacity(0.3),
                                width: 2,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor:
                                  Theme.of(context).colorScheme.surface,
                              backgroundImage:
                                  _profileImageUrl != null
                                      ? NetworkImage(_profileImageUrl!)
                                          as ImageProvider
                                      : _profileImage != null
                                      ? FileImage(_profileImage!)
                                      : const AssetImage(
                                        'assets/images/profile.png',
                                      ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: _showImagePickerOptions,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Theme.of(context).primaryColor,
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.userName,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        widget.userEmail,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.color?.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "My Account",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontSize: 16),
                ),
                buildListItem(Icons.person_outline, "Personal information"),
                buildListItem(
                  Icons.language,
                  "Language",
                  trailing: Text(
                    "English (US)",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                buildListItem(Icons.lock_outline, "Privacy Policy"),
                buildListItem(Icons.settings_outlined, "Setting"),
                const SizedBox(height: 20),
                Text(
                  "Appearance",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontSize: 16),
                ),
                buildListItem(
                  Icons.dark_mode_outlined,
                  "Dark Mode",
                  trailing: Switch(
                    value: themeController.themeMode == ThemeMode.dark,
                    onChanged: (bool value) {
                      themeController.toggleTheme(value);
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Notifications",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontSize: 16),
                ),
                buildListItem(
                  Icons.notifications_none,
                  "Push Notifications",
                  trailing: Switch(
                    value: _pushNotifications,
                    onChanged:
                        (val) => setState(() => _pushNotifications = val),
                  ),
                ),
                buildListItem(
                  Icons.notifications_active_outlined,
                  "Promotional Notifications",
                  trailing: Switch(
                    value: _promoNotifications,
                    onChanged:
                        (val) => setState(() => _promoNotifications = val),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "More",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontSize: 16),
                ),
                buildListItem(Icons.help_outline, "Help Center"),
                buildListItem(
                  Icons.logout,
                  "Log Out",
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Theme.of(context).iconTheme.color?.withOpacity(0.6),
                  ),
                  onTap: _logout,
                ),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Theme.of(
              context,
            ).primaryColor.withOpacity(0.4),
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            elevation: 8,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_florist),
                label: '',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.grass), label: ''),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
            ],
          ),
        );
      },
    );
  }
}
