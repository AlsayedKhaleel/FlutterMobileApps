// import 'package:edupro/core/widgets/make_snack_bar.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// ///This class is the app interface with the server.
// ///Will help me in APIs interactions.
// class FirebaseAuthHelper {
//   /// User signin using his email & password.
//   static void userLogin({
//     required String userMail,
//     required String userPassword,
//   }) async {
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: userMail,
//         password: userPassword,
//       );
//       makeSnackbar(title: "Hint", extra: "We sent you a verification email.");
//     } catch (e) {
//       makeSnackbar(
//         title: "Error",
//         extra: "The supplied auth credential is incorrect.",
//       );
//     }
//   }

//   /// User reset password email.
//   static void resetPassword({required String email2Reset}) async {
//     try {
//       await FirebaseAuth.instance.sendPasswordResetEmail(email: email2Reset);
//       makeSnackbar(title: "Hint", extra: "We sent you a reset email.");
//     } catch (e) {
//       print("=====================================");
//       print("resetPassword");
//       print("=====================================");
//     }
//   }

//   /// Check either the user has verified his email or not.
//   static Future<bool> isEmailVerified() async {
//     if (FirebaseAuth.instance.currentUser == null) {
//       return false;
//     }

//     try {
//       return FirebaseAuth.instance.currentUser?.emailVerified ?? false;
//     } catch (e) {
//       print("=====================================");
//       print("isEmailVerified");
//       print("=====================================");
//     }

//     return false;
//   }

//   /// Create a new user with an email & password.
//   static void createUser({
//     required String userMail,
//     required String userPassword,
//   }) async {
//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//         email: userMail,
//         password: userPassword,
//       );
//       makeSnackbar(title: "Hint", extra: "We sent you a verification email.");
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'email-already-in-use') {
//         makeSnackbar(
//           title: "Error",
//           extra: "The account already exists for that email.",
//         );
//       }
//     }
//   }

//   /// Send a user a verification email to the email he is trying to use.
//   static void sendEmailVerification() async {
//     try {
//       await FirebaseAuth.instance.setLanguageCode("ar");
//       await FirebaseAuth.instance.currentUser?.sendEmailVerification();
//       makeSnackbar(title: "Hint", extra: "We sent you a verification email.");
//     } catch (e) {
//       print("=====================================");
//       print("sendEmailVerification");
//       print("=====================================");
//     }
//   }

//   /// Check if the current app user is logged in or not.
//   static Future<bool> userLoggedIn() async {
//     try {
//       return FirebaseAuth.instance.currentUser != null;
//     } catch (e) {
//       print("=====================================");
//       print("userLoggedIn");
//       print("=====================================");
//     }
//     return false;
//   }

//   /// User sign out of his account.
//   static void userLogout() async {
//     await FirebaseAuth.instance.signOut();
//   }
// }
