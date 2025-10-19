import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:instagram_clone/home/media.dart';

class Post {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final List<Media> media;
  final String caption;
  final int likes;
  final int shares;
  final int comments;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.media,
    required this.caption,
    required this.likes,
    required this.shares,
    required this.comments,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Post.fromFirestore(
    DocumentSnapshot firestorePostDoc,
    DocumentSnapshot firestoreUserProfileDoc,
  ) {
    final firestorePostData =
        firestorePostDoc.data() as Map<String, dynamic>? ?? {};
    final firestoreUserProfileData =
        firestoreUserProfileDoc.data() as Map<String, dynamic>? ?? {};

    final mediaList = (firestorePostData["media"] as List?)
            ?.map((media) => Media.fromMap(media as Map<String, dynamic>))
            .toList() ??
        [];

    return Post(
      id: firestorePostDoc.id,
      userId: firestoreUserProfileDoc.id,
      userName: firestoreUserProfileData["userName"] ?? "Unknown",
      userAvatar: firestoreUserProfileData["avatar"] ?? "",
      media: mediaList,
      caption: firestorePostData["caption"] ?? "",
      likes: firestorePostData["likes"] ?? 0,
      shares: firestorePostData["shares"] ?? 0,
      comments: firestorePostData["comments"] ?? 0,
      createdAt: (firestorePostData["createdAt"] as Timestamp?)?.toDate() ??
          DateTime.now(),
      updatedAt: (firestorePostData["updatedAt"] as Timestamp?)?.toDate() ??
          DateTime.now(),
    );
  }
}

class NewPostMedia {
  final File file;
  final MediaType mediaType;

  NewPostMedia({required this.file, required this.mediaType});
}

class CreatePost {
  final DocumentReference createdBy;
  final List<Media> media;
  final String caption;
  final int likes;
  final int shares;
  final int comments;
  final DateTime createdAt;
  final DateTime updatedAt;

  CreatePost({
    required this.createdBy,
    required this.media,
    required this.caption,
    required this.likes,
    required this.shares,
    required this.comments,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() => {
        "createdBy": createdBy,
        "media": media.map((mediaItem) => (mediaItem.toMap())).toList(),
        "caption": caption,
        "likes": likes,
        "shares": shares,
        "comments": comments,
        "createdAt": Timestamp.fromDate(createdAt),
        "updatedAt": Timestamp.fromDate(updatedAt)
      };
}

class PostVideo {
  final Post post;
  final List<Media> videoMedia;

  PostVideo({required this.post, required this.videoMedia});
}
