import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_clone/home/media.dart';
import 'package:instagram_clone/user/user-profile.enums.dart';

class UserProfile {
  final String uid;
  final String email;
  final String userName;
  final String avatar;
  final String? bio;
  final String? firstName;
  final String? lastName;
  final Gender? gender;
  final String? phoneNumber;
  final String? website;
  final int? totalPosts;
  final int? totalFollowers;
  final int? totalFollowing;
  final List<String> followers;
  final List<String> following;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserProfile(
      {required this.userName,
      required this.avatar,
      this.bio,
      this.firstName,
      this.lastName,
      this.gender,
      this.phoneNumber,
      this.website,
      this.totalPosts,
      this.totalFollowers,
      this.totalFollowing,
      this.followers = const [],
      this.following = const [],
      this.createdAt,
      this.updatedAt,
      required this.uid,
      required this.email});

  factory UserProfile.fromFirebaseUser(User firebaseUser) {
    return UserProfile(
        uid: firebaseUser.uid,
        email: firebaseUser.email!,
        userName: firebaseUser.displayName!,
        avatar: firebaseUser.photoURL!);
  }

  UserProfile copyWith({
    String? email,
    String? userName,
    String? avatar,
    String? bio,
    String? firstName,
    String? lastName,
    Gender? gender,
    String? phoneNumber,
    String? website,
    int? totalPosts,
    int? totalFollowers,
    int? totalFollowing,
    List<String>? followers,
    List<String>? following,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      uid: uid,
      email: email ?? this.email,
      userName: userName ?? this.userName,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      totalPosts: totalPosts ?? this.totalPosts ?? 0,
      totalFollowers: totalFollowers ?? this.totalFollowers ?? 0,
      totalFollowing: totalFollowing ?? this.totalFollowing ?? 0,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory UserProfile.fromFirestore(DocumentSnapshot firestoreUserProfileDoc) {
    Map<String, dynamic> firestoreUserProfileData =
        firestoreUserProfileDoc.data() as Map<String, dynamic>;

    return UserProfile(
      uid: firestoreUserProfileDoc.id,
      userName: firestoreUserProfileData['userName'] ?? '',
      email: firestoreUserProfileData['email'] ?? '',
      avatar: firestoreUserProfileData['avatar'] ?? '',
      bio: firestoreUserProfileData['bio'] ?? '',
      firstName: firestoreUserProfileData['firstName'] ?? '',
      lastName: firestoreUserProfileData['lastName'] ?? '',
      gender: firestoreUserProfileData['gender'] == 'female'
          ? Gender.female
          : Gender.male,
      phoneNumber: firestoreUserProfileData['phoneNumber'],
      totalPosts: firestoreUserProfileData['totalPosts'] ?? 0,
      totalFollowers: firestoreUserProfileData['totalFollowers'] ?? 0,
      totalFollowing: firestoreUserProfileData['totalFollowing'] ?? 0,
      followers: List<String>.from(firestoreUserProfileData['followers'] ?? []),
      following: List<String>.from(firestoreUserProfileData['following'] ?? []),
      createdAt: firestoreUserProfileData['createdAt'] != null
          ? (firestoreUserProfileData['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: firestoreUserProfileData['updatedAt'] != null
          ? (firestoreUserProfileData['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "email": email,
      "userName": userName,
      "avatar": avatar,
      "bio": bio ?? "",
      "firstName": firstName ?? "",
      "lastName": lastName ?? "",
      "gender": gender == Gender.female ? "female" : "male",
      "phoneNumber": phoneNumber,
      "website": website ?? "",
      "totalPosts": totalPosts ?? 0,
      "totalFollowers": totalFollowers ?? 0,
      "totalFollowing": totalFollowing ?? 0,
      "followers": followers ?? [],
      "following": following ?? [],
      "createdAt": createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      "updatedAt": updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }
}

class UserPostMedia {
  final String userId;
  final Media media;
  final int mediaIndex;

  UserPostMedia(
      {required this.userId, required this.media, required this.mediaIndex});
}
