import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Text("Enter your email"),

            const SizedBox(height: 10),

            TextField(decoration: InputDecoration(hintText: "Email")),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text("Reset Password"),
            )
          ],
        ),
      ),
    );
  }
}