import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instagram_clone/app.components/app-bottom-navigation-bar.dart';
import 'package:instagram_clone/user/user-profile-gender-input.dart';
import 'package:instagram_clone/user/user-profile.components/user-profile-text-field.dart';
import 'package:instagram_clone/user/user-profile.dart';
import 'package:instagram_clone/user/user-profile.enums.dart';
import 'package:instagram_clone/user/user-profile.provider.dart';
import 'package:instagram_clone/user/user-profile.service.dart';

import 'package:provider/provider.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final UserProfileService _userProfileService = UserProfileService();
  UserProfile? _userProfile;
  final ImagePicker _pickedImagePicker = ImagePicker();
  bool _updatingProfile = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  late final TextEditingController _phoneNumberController =
      TextEditingController();
  Gender? _selectedGender;
  File? _pickedProfileImageFile;

  @override
  void initState() {
    setInitialValues();
    super.initState();
  }

  void setInitialValues() {
    final UserProfile? userProfile =
        context.read<UserProfileProvider>().userProfile;
    if (userProfile != null) {
      _userProfile = userProfile;
      _firstNameController.text = userProfile.firstName ?? "";
      _lastNameController.text = userProfile.lastName ?? "";
      _userNameController.text = userProfile.userName;
      _websiteController.text = userProfile.website ?? " ";
      _bioController.text = userProfile.bio ?? " ";
      _emailController.text = userProfile.email;
      _phoneNumberController.text = userProfile.phoneNumber ?? " ";
      _selectedGender = userProfile.gender;
    }
  }

  Future<void> _uploadProfilePhoto() async {
    try {
      final XFile? pickedProfileImage =
          await _pickedImagePicker.pickImage(source: ImageSource.gallery);

      if (pickedProfileImage == null) return;

      setState(() {
        _pickedProfileImageFile = File(pickedProfileImage.path);
      });
    } catch (error) {
      print(error);
    }
  }

  Future<void> _updateProfile() async {
    if (_userProfile == null) {
      return;
    }
    setState(() {
      _updatingProfile = true;
    });

    final userProfileToUpdate = _userProfile!.copyWith(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      userName: _userNameController.text,
      bio: _bioController.text,
      website: _websiteController.text,
      phoneNumber: _phoneNumberController.text,
      gender: _selectedGender,
      updatedAt: DateTime.now(),
    );
    UserProfile? updatedUserProfile = await _userProfileService
        .updateUserProfile(userProfileToUpdate, _pickedProfileImageFile);

    if (updatedUserProfile != null) {
      context.read<UserProfileProvider>().setUserProfile(updatedUserProfile);

      setState(() {
        _userProfile = updatedUserProfile;
      });
    }

    setState(() {
      _updatingProfile = false;
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _userNameController.dispose();
    _websiteController.dispose();
    _bioController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
            onPressed: setInitialValues, child: const Text("Cancel")),
        leadingWidth: 68.0,
        title: Center(
          child: const Text(
            "User Profile",
            style: TextStyle(fontSize: 16.0),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _updateProfile,
            child: _updatingProfile
                ? const CircularProgressIndicator()
                : const Text("Done",
                    style: TextStyle(fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          color: Colors.white,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              if (_userProfile == null)
                const Center(child: CircularProgressIndicator()),
              if (_userProfile != null)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Column(
                        children: [
                          SizedBox(
                            width: 100.0,
                            height: 100.0,
                            child: CircleAvatar(
                                backgroundImage: _pickedProfileImageFile != null
                                    ? FileImage(_pickedProfileImageFile!)
                                    : NetworkImage(_userProfile!.avatar)),
                          ),
                          TextButton(
                              onPressed: _uploadProfilePhoto,
                              child: const Text("Change Profile Photo"))
                        ],
                      ),
                    ),
                    const Divider(
                      height: 1.0,
                      color: Colors.black12,
                    ),
                    Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UserProfileTextField(
                              label: "First Name",
                              controller: _firstNameController,
                              placeholder: "Enter first name",
                            ),
                            UserProfileTextField(
                              label: "Last Name",
                              controller: _lastNameController,
                              placeholder: "Enter last name",
                            ),
                            UserProfileTextField(
                              label: "User Name",
                              controller: _userNameController,
                              placeholder: "Enter username",
                            ),
                            UserProfileTextField(
                              label: "Website",
                              controller: _websiteController,
                              placeholder: "www.yoursite.com",
                              keyboardType: TextInputType.url,
                            ),
                            UserProfileTextField(
                              label: "Bio",
                              controller: _bioController,
                              placeholder: "Enter bio description",
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 40.0),
                              child: Text(
                                "Private Information",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            UserProfileTextField(
                              label: "Email",
                              controller: _emailController,
                              enabled: false,
                            ),
                            UserProfileTextField(
                              label: "Phone",
                              controller: _phoneNumberController,
                              placeholder: "Enter phone number",
                              keyboardType: TextInputType.phone,
                            ),
                            UserProfileGenderInput(
                                selectedGender: _selectedGender,
                                onChanged: (gender) {
                                  setState(() {
                                    _selectedGender = gender;
                                  });
                                }),
                          ],
                        ))
                  ],
                )
            ],
          ),
        ),
      )),
      bottomNavigationBar: const AppBottomNavigationBar(
        currentIndex: 4,
      ),
    );
  }
}
