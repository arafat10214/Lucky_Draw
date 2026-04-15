import 'package:flutter/material.dart';
import 'package:lucky_draw_app/Core/Widgets/Build_Text_feild.dart';
import 'package:lucky_draw_app/Presentation/logiin_screen.dart';
import 'package:lucky_draw_app/Provider/auth_provider.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Register",
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 21, 74, 209),
        ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              BuildTextField(icon: Icons.person, hint: "Email", controller: email),
          
               SizedBox(height: 10),
              BuildTextField(icon: Icons.lock, hint: "Password", controller: pass, isPassword: true),
                             SizedBox(height: 10),
              BuildTextField(icon: Icons.lock, hint: "Confirm Password", controller: pass, isPassword: true),
          
              const SizedBox(height: 20),
          
              SizedBox(
                height: 60,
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
                    backgroundColor: Color.fromARGB(255, 21, 74, 209),
                  ),
                  onPressed: () async {
                          
                    await auth.register(
                        email.text.trim(),
                        pass.text.trim());
                          
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Register Success")),
                    );
                          
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>  LoginScreen()));
                  },
                  child: const Text("Register",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}