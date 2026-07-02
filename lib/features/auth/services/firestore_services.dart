import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<void> saveUser({
    required String uid,
    required String name,
    required String email,
    required String country,
    required String countryCode,
    required String phone,
    required String fullPhone,
  }) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email': email,
        'country': country,
        'countryCode': countryCode,
        'phone': phone,
        'fullPhone': fullPhone,
        'createdAt': FieldValue.serverTimestamp(),
      });

      print('==============================');
      print('Firestore Saved Successfully');
      print('==============================');
    } catch (e, s) {
      print('==============================');
      print('Firestore Error');
      print(e);
      print(s);
      print('==============================');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>?> getUserByPhone(
      String phone,
      ) async {
    final result = await _firestore
        .collection('users')
        .where('phone', isEqualTo: phone)
        .limit(1)
        .get();

    if (result.docs.isEmpty) {
      return null;
    }

    return result.docs.first.data();
  }
}