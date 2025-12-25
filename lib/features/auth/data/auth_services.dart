import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Ensure this is not 'const' and has no trailing periods
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void> initGoogleSignIn() async {
    await _googleSignIn.initialize(
      serverClientId:
          '1070023284806-0ne44ifln6uuhp4evef4emouonkoodjv.apps.googleusercontent.com',
    );
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // 1. Authentication (Sign in)
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      print(googleUser.email);
      // 2. Authorization (Request the Access Token)
      // In v7+, you get tokens via the authorizationClient
      final GoogleSignInClientAuthorization? auth = await googleUser
          .authorizationClient
          .authorizeScopes(['email', 'profile']);
      //
      // // 3. Obtain the idToken (Identity)
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      //
      // // 4. Create the Firebase Credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        //   // Use the token from the new authorization object
        accessToken: auth?.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } catch (e) {
      print("Google Auth Error: $e");
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  } // <--- Removed the "." that was here

  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      // Common codes: 'user-not-found', 'wrong-password', 'invalid-email'
      print("Login Error: ${e.code}");
      return null;
    }
  }

}
