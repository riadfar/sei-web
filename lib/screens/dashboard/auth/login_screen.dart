import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../utils/widgets.dart';
import '../../main/main_screen.dart';
import '../dashboard_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _usernameController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            width: MediaQuery.of(context).size.width * .5,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(defaultPadding),
                color: Colors.black38),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  const SizedBox(height: 40),
                  Image.asset(
                    'assets/images/logo.png',
                    height: 150,
                  ),
                  const SizedBox(height: 80),

                  CustomTextField(
                    textEditingController: _usernameController,
                    labelText: "Username",
                    icon: Icon(Icons.person),
                    hint: "Enter your username",
                  ),

                  const SizedBox(height: 20),

                  CustomTextField(
                    textEditingController: _passwordController,
                    labelText: "Password",
                    icon: Icon(Icons.lock),
                    hint: "Enter your password",
                    obscure: true,
                  ),
                  const SizedBox(height: 30),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final username = _usernameController.text.trim();
                        final password = _passwordController.text.trim();
                        // Handle login logic here
                        debugPrint('Username: $username, Password: $password');
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => MainScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
