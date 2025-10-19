import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:instagram_clone/home/media.dart';
import 'package:instagram_clone/posts/post.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class PostService {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;
  final uuid = const Uuid();

  Stream<List<Post>> getPosts() {
    return _firebaseFirestore
        .collection("posts")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .asyncMap((snapshot) async {
      List<Post> posts = [];

      for (QueryDocumentSnapshot<Map<String, dynamic>> firestorePostDoc
          in snapshot.docs) {
        DocumentReference userProfileRef = firestorePostDoc["createdBy"];
        DocumentSnapshot firestoreUserProfileDoc = await userProfileRef.get();
        posts
            .add(Post.fromFirestore(firestorePostDoc, firestoreUserProfileDoc));
      }
      return posts;
    });
  }

  Stream<List<Post>> getPostsByUserId(String userId) {
    return _firebaseFirestore
        .collection("posts")
        .snapshots()
        .asyncMap((snapshot) async {
      List<Post> posts = [];

      final filteredDocs = snapshot.docs.where((doc) {
        final createdBy = doc.data()['createdBy'];
        if (createdBy is DocumentReference) {
          return createdBy.id == userId;
        } else if (createdBy is String) {
          return createdBy == userId;
        }
        return false;
      }).toList();

      for (var doc in filteredDocs) {
        DocumentReference userProfileRef = doc["createdBy"];
        DocumentSnapshot userProfileDoc;
        if (userProfileRef is DocumentReference) {
          userProfileDoc = await userProfileRef.get();
        } else {
          userProfileDoc = await _firebaseFirestore
              .collection("user-profile")
              .doc(userId)
              .get();
        }
        posts.add(Post.fromFirestore(doc, userProfileDoc));
      }

      return posts;
    });
  }

  Future<Media?> _uploadPostMedia(NewPostMedia newPostMedia) async {
    try {
      final path = newPostMedia.file.path;
      final ext = path.split(".").last.toLowerCase();
      final filename = '${uuid.v4()}.$ext';
      final ref = _firebaseStorage.ref().child("post-media").child(filename);

      if (newPostMedia.mediaType == MediaType.image) {
        final compressedData = await FlutterImageCompress.compressWithFile(
          path,
          minWidth: 1080,
          minHeight: 1080,
          quality: 85,
        );

        if (compressedData == null) {
          return null;
        }

        final uploadTask = ref.putData(compressedData);
        final snapshot = await uploadTask;
        final downloadUrl = await snapshot.ref.getDownloadURL();

        return Media(value: downloadUrl, type: newPostMedia.mediaType);
      } else if (newPostMedia.mediaType == MediaType.video) {
        final uploadTask = ref.putFile(newPostMedia.file);
        final snapshot = await uploadTask;
        final downloadUrl = await snapshot.ref.getDownloadURL();

        return Media(value: downloadUrl, type: newPostMedia.mediaType);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<DocumentReference?> createPost(
      {required String userId,
      required String caption,
      required List<NewPostMedia> newPostMediaList}) async {
    try {
      final newMediaList = await Future.wait(newPostMediaList
          .map((newPostMedia) => _uploadPostMedia(newPostMedia)));

      final nonNullNewMediaList = newMediaList.whereType<Media>().toList();

      if (nonNullNewMediaList.isEmpty) {
        return null;
      }

      final userRef = _firebaseFirestore.collection("user-profile").doc(userId);

      final postData = CreatePost(
          createdBy: userRef,
          media: nonNullNewMediaList,
          caption: caption,
          likes: 0,
          shares: 0,
          comments: 0,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now());

      DocumentReference postDocumentReference =
          await _firebaseFirestore.collection("posts").add(postData.toMap());
      return postDocumentReference;
    } catch (error) {
      return null;
    }
  }

  Future<void> updatePost(
      String postId, Map<String, dynamic> updateData) async {
    try {
      final dataToUpdate = Map<String, dynamic>.from(updateData);
      dataToUpdate["updatedAt"] = Timestamp.now();

      await _firebaseFirestore
          .collection("posts")
          .doc(postId)
          .update(dataToUpdate);
    } catch (error) {
      rethrow;
    }
  }

  Future<void> incrementLikes(String postId) async {
    await updatePost(postId, {"likes": FieldValue.increment(1)});
  }

  Future<void> incrementComments(String postId) async {
    await updatePost(postId, {"comments": FieldValue.increment(1)});
  }

  Future<void> incrementShares(String postId) async {
    await updatePost(postId, {"shares": FieldValue.increment(1)});
  }
}
