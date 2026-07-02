import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'firestore_services.dart';

class AuthServices {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static Future<UserCredential> createAccount(
      String email,
      String password,
      String name, {
        String phone = '',
        String country = '',
        String countryCode = '',
        String fullPhone = '',
      }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await credential.user!.updateDisplayName(name);
      await credential.user!.sendEmailVerification();

      await FirestoreServices.saveUser(
        uid: credential.user!.uid,
        name: name,
        email: email,
        phone: phone,
        country: country,
        countryCode: countryCode,
        fullPhone: fullPhone,
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "weak-password":
          throw "The password provided is too weak.";

        case "email-already-in-use":
          throw "The account already exists for that email.";

        default:
          rethrow;
      }
    }
  }

  static Future<UserCredential> login(
      String email,
      String password,
      ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (_) {
      throw "Invalid Email Or Password";
    }
  }

  static Future<User?> signInWithGoogle() async {
    await GoogleSignIn.instance.initialize(
      serverClientId:
      "736014101756-rpgtgcloaep2n0osoimihggriirj165p.apps.googleusercontent.com",
    );

    final GoogleSignInAccount? googleUser =
    await GoogleSignIn.instance.authenticate();

    if (googleUser == null) {
      return null;
    }

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential =
    await _auth.signInWithCredential(credential);

    final user = userCredential.user;

    if (user != null) {
      await FirestoreServices.saveUser(
        uid: user.uid,
        name: user.displayName ?? '',
        email: user.email ?? '',
        phone: '',
        country: '',
        countryCode: '',
        fullPhone: '',
      );
    }

    return user;
  }

  static Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required PhoneCodeSent codeSent,
    required PhoneVerificationCompleted verificationCompleted,
    required PhoneVerificationFailed verificationFailed,
    required PhoneCodeAutoRetrievalTimeout codeAutoRetrievalTimeout,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  static Future<UserCredential> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    return await _auth.signInWithCredential(
      credential,
    );
  }

  static Future<UserCredential> signInWithPhoneCredential(
      PhoneAuthCredential credential,
      ) async {
    return await _auth.signInWithCredential(
      credential,
    );
  }

  static Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }
}