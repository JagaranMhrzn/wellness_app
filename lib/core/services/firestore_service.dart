import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../constants/cloud_firestore_constant.dart';
import 'fcm_services.dart';

class FireStoreService {
  final String _generateUniqueId = Uuid().v4();

  /// Inserts a new user record into the Firestore `users` collection.
  ///
  /// This method creates a new document in the `users` collection with the provided
  /// [uuid] as the document ID. The document includes the user's [email], [name],
  /// and sets the default `userRole` as `"customer"`.
  ///
  /// Parameters:
  /// - [email]: The user's email address.
  /// - [name]: The user's full name.
  /// - [uuid]: The unique identifier (UID) of the user (from Firebase Auth).
  ///
  /// Logs an error message if the operation fails.
  Future<void> insertNewUserData({
    required String email,
    required String name,
    required String uuid,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(
            CloudFireStoreConstant.userTable,
          ) // "users" is your collection (table)
          .doc(uuid) // document ID (row key)
          .set({
            'email': email, // fields (columns)
            'name': name, // fields (columns)
            'userRole': 'customer', // fields (columns)
          });
    } catch (e) {
      log("Failed to add new user data [insertNewUserData] : $e");
    }
  }

  /// Retrieves a single user's data from the Firestore `users` collection using their [email].
  ///
  /// Queries the `users` collection for a document where the `email` field matches
  /// the provided [email]. Returns a map of user data if found, or an empty map if not found.
  ///
  /// Parameters:
  /// - [email]: The email address of the user to retrieve.
  ///
  /// Returns:
  /// - A `Map<String, dynamic>` containing the user data if found.
  /// - An empty map if no user is found or an error occurs.
  ///
  /// Logs an error message if the query fails.
  Future<Map<String, dynamic>> getUserByEmail({required String email}) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection(CloudFireStoreConstant.userTable)
          .where('email', isEqualTo: email)
          .get();

      if (snapshot.docs.isEmpty) {
        return {};
      } else {
        return snapshot.docs.first.data();
      }
    } catch (e) {
      log("Failed to get user data [getUserByEmail]: $e");
      return {};
    }
  }

  /// Retrieves all user documents from the Firestore `users` collection.
  ///
  /// Fetches all documents within the `users` collection and maps each document to
  /// a `Map<String, dynamic>`. Useful for admin dashboards or reporting tools.
  ///
  /// Returns:
  /// - A `List<Map<String, dynamic>>` containing all user data.
  /// - An empty list if no users are found or an error occurs.
  ///
  /// Logs an error message if the fetch operation fails.
  Future<List<Map<String, dynamic>>> getUserData() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection(CloudFireStoreConstant.userTable)
          .get();

      // Convert each document into a map
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      log("Failed to get user data [getUserData]: $e");
      return []; // Return empty list instead of null for safer usage
    }
  }

  /// Deletes a user document from the Firestore `users` collection by [userId].
  ///
  /// Removes the document identified by [userId] from the `users` collection.
  ///
  /// Parameters:
  /// - [userId]: The UID (document ID) of the user to be deleted.
  ///
  /// Logs a success message on successful deletion, or an error message if it fails.
  Future<void> deleteUser(String userId) async {
    try {
      await FirebaseFirestore.instance
          .collection(CloudFireStoreConstant.userTable)
          .doc(userId)
          .delete();

      log("User with ID $userId deleted successfully.");
    } catch (e) {
      log("Failed to delete user [deleteUser]: $e");
    }
  }

  /// Updates an existing user document in the Firestore `users` collection.
  ///
  /// Updates the user document identified by [uuid] with the new [email] and [name].
  /// Also resets the `userRole` to `"customer"`. This may be useful for resetting user roles or correcting details.
  ///
  /// Parameters:
  /// - [email]: The new email address of the user.
  /// - [name]: The new full name of the user.
  /// - [uuid]: The document ID (UID) of the user to be updated.
  ///
  /// Logs an error message if the update fails.
  Future<void> updateUserData({
    required String email,
    required String name,
    required String uuid,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(
            CloudFireStoreConstant.userTable,
          ) // "users" is your collection (table)
          .doc(uuid) // document ID (row key)
          .update({
            'email': email, // fields (columns)
            'name': name, // fields (columns)
            'userRole': 'customer', // fields (columns)
          });
    } catch (e) {
      log("Failed to add new user data [insertNewUserData] : $e");
    }
  }

  /// Updates the FCM token of a user in Firestore based on their email address.
  ///
  /// This function performs the following steps:
  /// 1. Retrieves the current device's FCM token using `FCMServices`.
  /// 2. Queries the Firestore `userTable` collection to find the user document
  ///    where the `email` field matches the provided [email].
  /// 3. If the user is found, updates the `fcmToken` field in the corresponding
  ///    document with the newly retrieved token.
  ///
  /// If the FCM token is null or the user is not found, it logs an appropriate message.
  ///
  /// Example usage:
  /// ```dart
  /// await updateCurrentUserFCMToken('user@example.com');
  /// ```
  ///
  /// Throws no exceptions, but logs errors in case of failure.
  ///
  /// Parameters:
  /// - [email] : The email address of the user whose FCM token needs to be updated.
  Future<void> updateCurrentUserFCMToken(String email) async {
    try {
      String? fcmToken = await FCMServices().getFCMToken();
      if (fcmToken != null) {
        final querySnapshot = await FirebaseFirestore.instance
            .collection(CloudFireStoreConstant.userTable)
            .where('email', isEqualTo: email)
            .limit(1) // Assuming email is unique
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          final docId = querySnapshot.docs.first.id;

          await FirebaseFirestore.instance
              .collection(CloudFireStoreConstant.userTable)
              .doc(docId)
              .update({'fcmToken': fcmToken});
        } else {
          log('User with email $email not found.');
        }
      }
    } catch (e) {
      log("failed to update fcm token");
    }
  }

  Future<void> insertDataIntoCategories({
    required String userId,
    required String categoryName,
  }) async {
    try {
      String id = _generateUniqueId;
      await FirebaseFirestore.instance
          .collection(CloudFireStoreConstant.categoryTable)
          .doc(categoryName)
          .set({'userId': userId, 'name': categoryName, 'id': id});
    } catch (e) {
      log("Failed to add new user data [insertNewUserData] : $e");
    }
  }

  Future<void> insertDataIntoPreferences({
    required String categoryName,
    required String preferenceName,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(CloudFireStoreConstant.preferenceTable)
          .doc(preferenceName)
          .set({'categoryName': categoryName, 'name': preferenceName});
    } catch (e) {
      log("Failed to add new user data [insertNewUserData] : $e");
    }
  }

  Future<Map<String, dynamic>> fetchUserDataWithCategoriesAndPreferences(
    String userId,
  ) async {
    try {
      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      // 1. Fetch user data
      final userDoc = await firestore
          .collection(CloudFireStoreConstant.userTable)
          .doc(userId)
          .get();
      if (!userDoc.exists) throw Exception('User not found');

      final userData = userDoc.data()!;

      // 2. Fetch categories for the user
      final categorySnapshot = await firestore
          .collection(CloudFireStoreConstant.categoryTable)
          .where('userId', isEqualTo: userId)
          .get();

      List<Map<String, dynamic>> categoriesWithPreferences = [];

      for (var categoryDoc in categorySnapshot.docs) {
        final categoryData = categoryDoc.data();

        // 3. Fetch preferences for each category
        final preferenceSnapshot = await firestore
            .collection(CloudFireStoreConstant.preferenceTable)
            .where('categoryName', isEqualTo: categoryData['name'])
            .get();

        final preferences = preferenceSnapshot.docs
            .map((doc) => doc.data())
            .toList();

        categoriesWithPreferences.add({
          'category': categoryData,
          'preferences': preferences,
        });
      }

      // 4. Combine user and category/preference data
      return {'user': userData, 'categories': categoriesWithPreferences};
    } catch (e) {
      log("Error fetching user data with categories and preferences: $e");
      rethrow;
    }
  }
}
