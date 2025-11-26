import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_village/models/user_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ---------- AUTHENTICATION ----------

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Get auth state stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await userCredential.user?.updateDisplayName(fullName);

      // Create user profile in Firestore
      await createUserProfile(
        uid: userCredential.user!.uid,
        email: email,
        fullName: fullName,
      );

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Create user profile in Firestore
  Future<void> createUserProfile({
    required String uid,
    required String email,
    required String fullName,
  }) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'email': email,
        'fullName': fullName,
        'role': 'user',
        'isActive': true,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to create user profile: $e';
    }
  }

  // Get user profile from Firestore
  Future<DocumentSnapshot> getUserProfile(String uid) async {
    try {
      return await _firestore.collection('users').doc(uid).get();
    } catch (e) {
      throw 'Failed to get user profile: $e';
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    required String uid,
    Map<String, dynamic>? data,
  }) async {
    try {
      if (data != null) {
        data['updatedAt'] = FieldValue.serverTimestamp();
        await _firestore.collection('users').doc(uid).update(data);
      }
    } catch (e) {
      throw 'Failed to update user profile: $e';
    }
  }

  // Get current user profile as UserModel
  Future<UserModel?> getCurrentUserProfile() async {
    try {
      if (currentUser != null) {
        DocumentSnapshot doc = await getUserProfile(currentUser!.uid);
        if (doc.exists) {
          return UserModel.fromMap(doc.data() as Map<String, dynamic>);
        }
      }
      return null;
    } catch (e) {
      throw 'Failed to get current user profile: $e';
    }
  }

  // Check if user is authenticated
  bool get isAuthenticated => currentUser != null;

  // ---------- USER PREFERENCES ----------

  // Save user preferences
  Future<void> saveUserPreferences({
    required String userId,
    required Map<String, dynamic> preferences,
  }) async {
    try {
      await _firestore.collection('userPreferences').doc(userId).set({
        'userId': userId,
        ...preferences,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to save preferences: $e';
    }
  }

  // Get user preferences
  Future<Map<String, dynamic>?> getUserPreferences(String userId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('userPreferences').doc(userId).get();
      if (doc.exists) {
        return doc.data() as Map<String, dynamic>?;
      }
      return null;
    } catch (e) {
      throw 'Failed to get preferences: $e';
    }
  }

  // Change password with current password verification
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      User? user = currentUser;
      if (user == null) throw 'User not logged in';

      // Create credential with current password
      AuthCredential credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );

      // Reauthenticate user
      await user.reauthenticateWithCredential(credential);

      // Update password
      await user.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      throw 'Failed to change password: ${e.toString()}';
    }
  }

  // Delete user account and all associated data
  Future<void> deleteAccount(String currentPassword) async {
    try {
      User? user = currentUser;
      if (user == null) throw 'User not logged in';

      // Create credential for reauthentication
      AuthCredential credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );

      // Reauthenticate user
      await user.reauthenticateWithCredential(credential);

      // Delete user data from Firestore
      await _deleteUserData(user.uid);

      // Delete Firebase Auth account
      await user.delete();
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e.code);
    } catch (e) {
      throw 'Failed to delete account: ${e.toString()}';
    }
  }

  // Delete all user data from Firestore
  Future<void> _deleteUserData(String uid) async {
    try {
      // Delete user profile
      await _firestore.collection('users').doc(uid).delete();

      // Delete user preferences
      await _firestore.collection('userPreferences').doc(uid).delete();

      // TODO: Delete other user-related data as needed
      // (announcements created by user, etc.)
    } catch (e) {
      throw 'Failed to delete user data: $e';
    }
  }

  // Helper method to get user-friendly error messages
  String _getAuthErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No user found with this email address.';
      case 'wrong-password':
        return 'Current password is incorrect.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'Signing in with Email and Password is not enabled.';
      case 'network-request-failed':
        return 'Network error occurred. Please check your connection.';
      case 'requires-recent-login':
        return 'Please log out and log back in before changing your password.';
      default:
        return 'An error occurred. Please try again.';
    }
  }

  // ---------- ANNOUNCEMENTS ----------
  Stream<QuerySnapshot> getAnnouncements() {
    return _firestore.collection('announcements').snapshots();
  }

  Future<void> addAnnouncement(String title, String content) async {
    await _firestore.collection('announcements').add({
      'title': title,
      'content': content,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateAnnouncement(
      String docId, String title, String content) async {
    await _firestore.collection('announcements').doc(docId).update({
      'title': title,
      'content': content,
    });
  }

  Future<void> deleteAnnouncement(String docId) async {
    await _firestore.collection('announcements').doc(docId).delete();
  }
}
