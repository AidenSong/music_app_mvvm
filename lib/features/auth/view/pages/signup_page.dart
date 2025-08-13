import 'package:flutter/material.dart';
import 'package:music_app_mvvm/core/theme/app_pallete.dart';
import 'package:music_app_mvvm/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:music_app_mvvm/features/auth/view/widgets/custom_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();


  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    formKey.currentState!.validate();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sign Up.",
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              CustomField(
                controller: nameController,
                hintText: "Name",
              ),
              SizedBox(height: 15),
              CustomField(
                controller: emailController,
                hintText: "Email",
              ),
              SizedBox(height: 15),
              CustomField(
                controller: passwordController,
                isObscureText: true,
                hintText: "Password",
              ),
              SizedBox(height: 20),
              AuthGradientButton(),
              SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: Theme.of(context).textTheme.titleMedium,
                  children: [
                    TextSpan(
                      text: "Sign in",
                      style: TextStyle(
                        color: AppPallete.gradient2,
                        fontWeight: FontWeight.bold,
                      )
                    ),
                  ]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
