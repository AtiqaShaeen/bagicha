import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';

import 'digital_garden.dart';
import 'home.dart';
import 'profile.dart';
import 'search.dart';
import 'plant_camera_screen.dart';

class PlantFormScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userUid;
  final DocumentSnapshot? plantDoc;

  const PlantFormScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.userUid,
    this.plantDoc,
  });

  @override
  State<PlantFormScreen> createState() => _PlantFormScreenState();
}

class _PlantFormScreenState extends State<PlantFormScreen> {
  late final CollectionReference plantsCollection;
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  late TextEditingController nameController;
  late TextEditingController nicknameController;
  late TextEditingController notesController;
  late String category;
  late String placement;
  late String sunlight;
  late String wateringHabit;
  DateTime? plantationDate;

  File? _imageFile;
  String? existingImageUrl; // Add this to track existing image

  @override
  void initState() {
    super.initState();
    plantsCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userUid)
        .collection('plants');

    final isEditing = widget.plantDoc != null;
    final plantData =
        isEditing ? widget.plantDoc!.data() as Map<String, dynamic> : null;

    nameController = TextEditingController(
      text: isEditing ? (plantData!['name'] ?? '') : '',
    );
    nicknameController = TextEditingController(
      text: isEditing ? (plantData!['nickname'] ?? '') : '',
    );
    notesController = TextEditingController(
      text: isEditing ? (plantData!['notes'] ?? '') : '',
    );
    category = isEditing ? (plantData!['category'] ?? 'Indoor') : 'Indoor';
    placement = isEditing ? (plantData!['placement'] ?? 'Window') : 'Window';
    sunlight = isEditing ? (plantData!['sunlight'] ?? 'Full Sun') : 'Full Sun';
    wateringHabit =
        isEditing
            ? (plantData!['wateringHabit'] ?? 'Every few days')
            : 'Every few days';

    // Handle plantation date more safely
    if (isEditing && plantData!['plantationDate'] != null) {
      try {
        if (plantData['plantationDate'] is Timestamp) {
          plantationDate = (plantData['plantationDate'] as Timestamp).toDate();
        }
      } catch (e) {
        print('Error parsing plantation date: $e');
        plantationDate = null;
      }
    }

    // Store existing image URL
    if (isEditing && plantData!['imageUrl'] != null) {
      existingImageUrl = plantData['imageUrl'];
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    nicknameController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void _showImagePickerOptions() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Plant Picture',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green[700],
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
                    if (_imageFile != null || existingImageUrl != null)
                      _buildCompactImageOption(
                        icon: Icons.delete_outline,
                        label: 'Remove',
                        onTap: () {
                          Navigator.pop(context);
                          _removeImage();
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
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: isDestructive ? Colors.red[50] : Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDestructive ? Colors.red[200]! : Colors.green[200]!,
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: isDestructive ? Colors.red[600] : Colors.green[700],
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDestructive ? Colors.red[600] : Colors.black87,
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
        setState(() {
          _imageFile = File(pickedFile!.path);
        });
        _showSnackBar('Plant picture updated successfully!', false);
      }
    } catch (e) {
      print('Error taking photo: $e');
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
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Confirm Photo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.green[700],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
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
                              side: BorderSide(color: Colors.grey[400]!),
                            ),
                          ),
                          child: const Text(
                            'Retake',
                            style: TextStyle(color: Colors.black87),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Use This Photo'),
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
        setState(() {
          _imageFile = File(pickedFile.path);
        });
        _showSnackBar('Plant picture updated successfully!', false);
      }
    } catch (e) {
      print('Error selecting image: $e');
      _showSnackBar('Failed to select image. Please try again.', true);
    }
  }

  void _removeImage() {
    setState(() {
      _imageFile = null;
      existingImageUrl = null; // Clear existing image URL too
    });
    _showSnackBar('Plant picture removed successfully!', false);
  }

  void _showSnackBar(String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red[600] : Colors.green[600],
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildImageDisplay() {
    if (_imageFile != null) {
      // Show new image file
      return Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: FileImage(_imageFile!),
            fit: BoxFit.cover,
          ),
        ),
      );
    } else if (existingImageUrl != null) {
      // Show existing network image
      return Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(existingImageUrl!),
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.plantDoc != null ? 'Edit Plant' : 'Add New Plant',style: TextStyle(color: Colors.white, fontSize: 20)),
        backgroundColor: const Color.fromARGB(255, 154, 182, 136),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Plant Name
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Plant Name'),
                  validator:
                      (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Enter plant name'
                              : null,
                ),
                const SizedBox(height: 10),

                // Nickname
                TextFormField(
                  controller: nicknameController,
                  decoration: const InputDecoration(
                    labelText: 'Nickname (optional)',
                  ),
                ),
                const SizedBox(height: 10),

                // Category
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    labelText: 'Plant Type / Category',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Indoor', child: Text('Indoor')),
                    DropdownMenuItem(value: 'Outdoor', child: Text('Outdoor')),
                    DropdownMenuItem(
                      value: 'Flowering',
                      child: Text('Flowering'),
                    ),
                    DropdownMenuItem(
                      value: 'Succulent',
                      child: Text('Succulent'),
                    ),
                    DropdownMenuItem(
                      value: 'Vegetable',
                      child: Text('Vegetable'),
                    ),
                    DropdownMenuItem(value: 'Tree', child: Text('Tree')),
                    DropdownMenuItem(value: 'Herb', child: Text('Herb')),
                  ],
                  onChanged: (val) => setState(() => category = val!),
                ),
                const SizedBox(height: 20),

                // Enhanced Photo Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green[200]!),
                  ),
                  child: Column(
                    children: [
                      if (_imageFile != null || existingImageUrl != null) ...[
                        _buildImageDisplay(),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton.icon(
                              onPressed: _showImagePickerOptions,
                              icon: const Icon(Icons.edit),
                              label: const Text('Change Photo'),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.green[700],
                              ),
                            ),
                            const SizedBox(width: 12),
                            TextButton.icon(
                              onPressed: _removeImage,
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Remove'),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.red[600],
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Icon(
                          Icons.add_a_photo,
                          size: 48,
                          color: Colors.green[700],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Add Plant Photo',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Capture or select a photo of your plant',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _showImagePickerOptions,
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Add Photo'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Placement
                DropdownButtonFormField<String>(
                  value: placement,
                  decoration: const InputDecoration(
                    labelText: 'Where is it placed?',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Window', child: Text('Window')),
                    DropdownMenuItem(value: 'Balcony', child: Text('Balcony')),
                    DropdownMenuItem(value: 'Garden', child: Text('Garden')),
                    DropdownMenuItem(
                      value: 'Living Room',
                      child: Text('Living Room'),
                    ),
                    DropdownMenuItem(value: 'Bedroom', child: Text('Bedroom')),
                    DropdownMenuItem(value: 'Office', child: Text('Office')),
                  ],
                  onChanged: (val) => setState(() => placement = val!),
                ),
                const SizedBox(height: 10),

                // Sunlight
                DropdownButtonFormField<String>(
                  value: sunlight,
                  decoration: const InputDecoration(
                    labelText: 'Sunlight Exposure',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Full Sun',
                      child: Text('Full Sun'),
                    ),
                    DropdownMenuItem(
                      value: 'Partial Light',
                      child: Text('Partial Light'),
                    ),
                    DropdownMenuItem(
                      value: 'No Direct Light',
                      child: Text('No Direct Light'),
                    ),
                  ],
                  onChanged: (val) => setState(() => sunlight = val!),
                ),
                const SizedBox(height: 10),

                // Watering Habit
                DropdownButtonFormField<String>(
                  value: wateringHabit,
                  decoration: const InputDecoration(
                    labelText: 'Watering Habit',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Every day',
                      child: Text('Every day'),
                    ),
                    DropdownMenuItem(
                      value: 'Every few days',
                      child: Text('Every few days'),
                    ),
                    DropdownMenuItem(value: 'Weekly', child: Text('Weekly')),
                    DropdownMenuItem(
                      value: 'Only when soil is dry',
                      child: Text('Only when soil is dry'),
                    ),
                    DropdownMenuItem(
                      value: 'Not sure',
                      child: Text('Not sure'),
                    ),
                  ],
                  onChanged: (val) => setState(() => wateringHabit = val!),
                ),
                const SizedBox(height: 10),

                // Date Planted
                GestureDetector(
                  onTap: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: plantationDate ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        plantationDate = pickedDate;
                      });
                    }
                  },
                  child: AbsorbPointer(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: plantationDate != null
                            ? DateFormat.yMMMd().format(plantationDate!)
                            : 'Date Acquired / Planted',
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      validator:
                          (_) =>
                              plantationDate == null
                                  ? 'Select plantation date'
                                  : null,
                    ),
                  ),
                ),
                
                // Notes
                TextFormField(
                  controller: notesController,
                  decoration: const InputDecoration(labelText: 'User Notes'),
                  maxLines: 3,
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: isLoading ? null : () => _savePlant(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child:
                      isLoading
                          ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                          : const Text(
                            'Save Plant',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        backgroundColor: const Color(0xFFD5E5C2),
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.green[300],
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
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

  Future<void> _savePlant() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      String? imageUrl =
          existingImageUrl; // Start with existing URL if available

      // Upload new image if one was selected
      if (_imageFile != null) {
        try {
          // Generate unique filename to avoid conflicts
          final timestamp = DateTime.now().millisecondsSinceEpoch;
          final fileName = '${timestamp}_${path.basename(_imageFile!.path)}';

          final ref = FirebaseStorage.instance
              .ref()
              .child('users')
              .child(widget.userUid)
              .child('plant_images')
              .child(fileName);

          // Upload with metadata for better management
          final uploadTask = ref.putFile(
            _imageFile!,
            SettableMetadata(contentType: 'image/jpeg'),
          );

          await uploadTask;
          imageUrl = await ref.getDownloadURL();
          print('Image uploaded successfully: $imageUrl');
        } catch (e) {
          print('Error uploading image: $e');
          _showSnackBar(
            'Failed to upload image. Saving plant without image.',
            true,
          );
          // Continue without image rather than failing completely
          imageUrl = existingImageUrl; // Keep existing image if update fails
        }
      }

      // Prepare plant data with better null handling
      final plantData = <String, dynamic>{
        'name': nameController.text.trim(),
        'nickname':
            nicknameController.text.trim().isEmpty
                ? null
                : nicknameController.text.trim(),
        'category': category,
        'placement': placement,
        'sunlight': sunlight,
        'wateringHabit': wateringHabit,
        'plantationDate':
            plantationDate != null ? Timestamp.fromDate(plantationDate!) : null,
        'notes':
            notesController.text.trim().isEmpty
                ? null
                : notesController.text.trim(),
        'timestamp': FieldValue.serverTimestamp(),
        'imageUrl': imageUrl,
        'userUid': widget.userUid, // Add user reference for security
      };

      // Remove null values to keep Firestore clean
      plantData.removeWhere(
        (key, value) => value == null && key != 'nickname' && key != 'notes',
      );

      DocumentReference? plantRef;

      if (widget.plantDoc != null) {
        // Update existing plant
        await plantsCollection.doc(widget.plantDoc!.id).update(plantData);
        plantRef = plantsCollection.doc(widget.plantDoc!.id);
        _showSnackBar('Plant updated successfully!', false);
        print('Plant updated successfully with ID: ${widget.plantDoc!.id}');
      } else {
        // Add new plant
        plantRef = await plantsCollection.add(plantData);
        _showSnackBar('Plant saved successfully!', false);
        print('New plant added successfully with ID: ${plantRef.id}');
      }

      // Navigate back to Digital Garden
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder:
                (_) => DigitalGardenScreen(
                  userName: widget.userName,
                  userEmail: widget.userEmail,
                  userUid: widget.userUid,
                  selectedIndex: 3,
                  highlightedPlantId: plantRef?.id,
                ),
          ),
        );
      }
    } catch (e) {
      print('Error saving plant: $e');
      String errorMessage = 'Error saving plant. Please try again.';

      // Provide more specific error messages
      if (e.toString().contains('permission')) {
        errorMessage =
            'Permission denied. Please check your Firebase security rules.';
      } else if (e.toString().contains('network')) {
        errorMessage = 'Network error. Please check your internet connection.';
      } else if (e.toString().contains('quota')) {
        errorMessage = 'Storage quota exceeded. Please contact support.';
      }

      _showSnackBar(errorMessage, true);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}
