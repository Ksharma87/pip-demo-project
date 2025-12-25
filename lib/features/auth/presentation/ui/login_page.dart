import 'dart:async';
import 'package:e_commerce_app/routes/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/validators.dart';
import '../../../../utils/view/snack_bar.dart';
import '../../data/auth_services.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
  class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late StreamSubscription<User?> _authListener;
  final _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _authService.initGoogleSignIn();
    _authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),

              // App Logo
              Icon(Icons.shopping_cart, size: 80, color: Colors.deepPurple),

              const SizedBox(height: 24),

              // Title
              const Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                'Login to continue',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              // Email
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Password
              TextField(
                controller: _passwordController,
                textInputAction: TextInputAction.done,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Login Button
              ElevatedButton(
                onPressed: () {
                  if (!Validators.isEmailEmpty(_emailController.value.text)) {
                    showTopSnackBar('Please enter email-Id', context);
                    return;
                  }

                  if (!Validators.isValidEmail(_emailController.value.text)) {
                    showTopSnackBar('Invalid email!', context);
                    return;
                  }

                  if (_passwordController.text.isEmpty) {
                    showTopSnackBar('Please enter password', context);
                    return;
                  }

                  _authService.signIn(_emailController.text.toString(),
                      _passwordController.text.toString()).then((user) {
                    if (user != null) {
                      print("User logged in: ${user.displayName}");
                      rootNavigatorKey.currentContext?.push("/home");
                    } else {
                      showTopSnackBar(
                          'Login failed. Please check your credentials.',
                          context);
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                child: const Text('Login', style: TextStyle(fontSize: 16)),
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (context.mounted) {
                    _login(context);
                    //context.go('/home'); // or '/home'
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
                child: const Text(
                  'Login with Google SSO',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),

            ],
          ),
        ),
      ),
    );
  }

  void _login(BuildContext context) async {
     _authService.signInWithGoogle().asStream().listen(
      (userCredential) async {
        if (userCredential != null) {
          User? user = FirebaseAuth.instance.currentUser;
          // This updates your local variable when the login completes
          if (user != null) {
            // forceRefresh: true will get a fresh token if the current one is old
            String? idToken = await user.getIdToken(true);

            print("Your JWT ID Token: $idToken");
            // Send this in your API Header: { "Authorization": "Bearer $idToken" }
          }
          print("User logged in: ${user?.displayName}");
          rootNavigatorKey.currentContext?.go('/home');
        }
      },
      onError: (error) {
        print("Stream Error: $error");
      }, onDone: () =>{ });

    _authListener = FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        print("Listener detected login: ${user.displayName}");
        _authListener.cancel();

      }
    });
  }

  @override
  void dispose() {
    _authListener.cancel();
    super.dispose();
  }
}
