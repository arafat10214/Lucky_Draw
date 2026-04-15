import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Presentation/logiin_screen.dart';
import 'package:lucky_draw_app/Provider/auth_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(Icons.person, size: 80),

            const SizedBox(height: 10),

            Text(
              auth.isGuest
                  ? "Guest User"
                  : "Logged User",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30 ),

            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: Color.fromARGB(255, 51, 70, 116),
                ),
                onPressed: () async {
              
                  await auth.logout();
              
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text("Logout", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),),
              ),
            )
          ],
        ),
      ),
    );
  }
}