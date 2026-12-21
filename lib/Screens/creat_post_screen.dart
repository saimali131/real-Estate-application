import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_application/Models/creat_post_model.dart';

class CreatPostScreen extends StatefulWidget {
  const CreatPostScreen({super.key});

  @override
  State<CreatPostScreen> createState() => _CreatPostScreenState();
}

class _CreatPostScreenState extends State<CreatPostScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  String? category;
  File? selectImage;
  bool isLoading = false;
  final ImagePicker picker = ImagePicker();

  Future<Map<String, String>> uploadImage() async {
    final url = Uri.parse(
      'https://api.cloudinary.com/v1_1/x65bqucm/image/upload',
    );

    final request = http.MultipartRequest('POST', url);

    request.fields['upload_preset'] = 'real_estate_images';

    request.files.add(
      await http.MultipartFile.fromPath('file', selectImage!.path),
    );

    final response =  await request.send(); 
    final result = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final data = jsonDecode(result.body);

      return {
        'imageUrl': data['secure_url'],
        'cloudinaryPublicId': data['public_id'],
      };
    } else {
      throw Exception('Image upload failed');
    }
  }

  Future<void> createPost() async {
    if (isLoading) return;

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        locationController.text.isEmpty ||
        priceController.text.isEmpty ||
        category == null ||
        selectImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields and select image'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('User not logged in');
      }

      final imageData = await uploadImage();

      PropertyModel property = PropertyModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        location: locationController.text.trim(),
        price: priceController.text.trim(),
        category: category!,
        status: 'available',
        userId: user.uid,
      );

      final propertyData = property.toMap();

      propertyData['imageUrl'] = imageData['imageUrl'];
      propertyData['cloudinaryPublicId'] = imageData['cloudinaryPublicId'];

      await FirebaseFirestore.instance
          .collection('properties')
          .add(propertyData);

      if (!mounted) return;

      titleController.clear();
      descriptionController.clear();
      locationController.clear();
      priceController.clear();

      setState(() {
        category = null;
        selectImage = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Property posted successfully!')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectImage = File(image.path);
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: height * 0.65 + 500,
          child: Stack(
            children: [
              Positioned(
                top: height * 0.063,
                left: width * 0.05,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: height * 0.04,
                    width: width * 0.1,
                    decoration: BoxDecoration(
                      border: BoxBorder.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromARGB(255, 123, 154, 169),
                    ),
                    child: Icon(
                      Icons.arrow_back,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: height * 0.06,
                left: width * 0.17,
                right: width * 0.1,
                child: Text(
                  "Create Your Post:",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.blueGrey,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              Positioned(
                top: height * 0.12,
                left: width * 0.1,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Property Title:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Write only title of property here.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: height * 0.18,
                left: width * 0.08,
                right: width * 0.1,
                child: TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: "Property Title",
                    prefixIcon: Icon(Icons.home_outlined),
                    contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: height * 0.28,
                left: width * 0.1,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Property Description:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Also write total Marls of property.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: height * 0.34,
                left: width * 0.08,
                right: width * 0.1,
                child: TextFormField(
                  controller: descriptionController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    hintText: "Property Description",
                    prefixIcon: Icon(Icons.description_outlined),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: height * 0.47,
                left: width * 0.1,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Location:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Write property location manually.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: height * 0.53,
                left: width * 0.08,
                right: width * 0.1,
                child: TextFormField(
                  controller: locationController,
                  decoration: InputDecoration(
                    hintText: "Property Location",
                    prefixIcon: Icon(Icons.location_on_outlined),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: height * 0.63,
                left: width * 0.1,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Price:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Enter total property price in PKR.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: height * 0.69,
                left: width * 0.08,
                right: width * 0.1,
                child: TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Property Price",
                    prefixIcon: Icon(Icons.currency_exchange),
                    prefixText: "Rs. ",
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: height * 0.785,
                left: width * 0.10,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Category:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Select category of property manually.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: height * 0.85,
                left: width * 0.10,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      category = 'For Rent';
                    });
                  },
                  child: Container(
                    width: width * 0.35,
                    height: 50,
                    decoration: BoxDecoration(
                      color: category == 'For Rent'
                          ? Colors.blueGrey
                          : Color.fromARGB(255, 199, 199, 199),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'For Rent',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: height * 0.85,
                left: width * 0.55,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      category = 'For Sale';
                    });
                  },
                  child: Container(
                    width: width * 0.35,
                    height: 50,
                    decoration: BoxDecoration(
                      color: category == 'For Sale'
                          ? Colors.blueGrey
                          : Color.fromARGB(255, 194, 193, 193),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'For Sale',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: height * 0.93,
                left: width * 0.10,
                right: width * 0.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Property Picture:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Select images of property from Gallery.",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: height * 0.99,
                left: width * 0.10,
                child: GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    width: width * 0.80,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: selectImage == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate,
                                size: 40,
                                color: Colors.grey,
                              ),
                              SizedBox(height: 8),
                              Text('Select Property Image'),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              selectImage!,
                              width: double.infinity,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
              ),
              Positioned(
                top: height * 1.21,
                left: width * 0.10,
                right: width * 0.10,
                child: SizedBox(
                  height: height * 0.06,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : createPost,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Create Post",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
