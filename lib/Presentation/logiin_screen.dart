import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Core/Widgets/button.dart';
import 'package:lucky_draw_app/Core/Widgets/buttonOutline.dart';
import 'package:lucky_draw_app/Presentation/Register_Screen.dart';
import 'package:provider/provider.dart';
import '../Provider/auth_provider.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final auth = Provider.of<AuthProvider>(context,listen:false);

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 60),

              Image.asset(
                'assets/images/logo.png',
                height: 120,
              ),

              const SizedBox(height: 20),

              const Text(
                "Welcome to LuckyDraw",
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff2F6BFF)),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: emailController,
                decoration: input("Phone or Email", Icons.person),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: passController,
                obscureText: true,
                decoration: input("Password", Icons.lock),
              ),

              const SizedBox(height: 25),

              GestureDetector(
                onTap: () async {

                  bool success =
                      await auth.login(
                          emailController.text,
                          passController.text);

                  if (!success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Invalid Login")),
                    );
                    return;
                  }

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const HomeScreen()),
                  );
                },
                child: button(text: "Login"),
              ),
               const SizedBox(height: 15),

              GestureDetector(
                onTap: (){ 
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>  RegisterScreen()),
                  );
                },
                child:  buttonOutline(text: "Register"),
              ),

              const SizedBox(height: 15),
              Divider(),
              const SizedBox(height: 5),
              RichText(text:  TextSpan(
                text: "Forget Password? ",
                style: TextStyle(color: Colors.grey, fontSize: 20),
              )),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () async {
                  await auth.guestLogin();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const HomeScreen()),
                  );
                },
                child:  buttonOutline(text: "Continue as Guest"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration input(String hint, IconData icon) {
    return InputDecoration(
      prefixIcon: Icon(icon),
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none),
    );
  }
}
