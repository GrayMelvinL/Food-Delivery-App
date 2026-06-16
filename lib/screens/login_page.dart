import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class LoginPage extends StatefulWidget {
  final void Function({required String name, required String email}) onLogin;

  const LoginPage({
    super.key,
    required this.onLogin,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameController = TextEditingController(text: 'Guest User');
  final emailController = TextEditingController(text: 'user@email.com');
  final passwordController = TextEditingController(text: '123456');
  bool registerMode = false;
  bool hidePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 26),
              const Center(
                child: CircleAvatar(
                  radius: 56,
                  backgroundColor: kOrangeLight,
                  child: Icon(Icons.delivery_dining, color: kOrange, size: 60),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                registerMode ? 'Create Account' : 'Welcome Back',
                style: const TextStyle(
                  fontSize: 34,
                  color: kOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Order your favourite food from nearby restaurants.',
                style: TextStyle(color: Colors.black45, fontSize: 16),
              ),
              const SizedBox(height: 26),
              if (registerMode) ...[
                TextField(
                  controller: nameController,
                  decoration: inputDecoration('Full Name', Icons.person),
                ),
                const SizedBox(height: 14),
              ],
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDecoration('Email', Icons.email),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: inputDecoration('Password', Icons.lock).copyWith(
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => hidePassword = !hidePassword),
                    icon: Icon(
                      hidePassword ? Icons.visibility_off : Icons.visibility,
                      color: kOrange,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  onPressed: submit,
                  child: Text(
                    registerMode ? 'Register' : 'Login',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kOrange,
                    side: const BorderSide(color: kOrange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  onPressed: () => widget.onLogin(
                    name: 'Google User',
                    email: 'google.user@email.com',
                  ),
                  icon: const Icon(Icons.g_mobiledata, size: 32),
                  label: const Text('Continue with Google'),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () => setState(() => registerMode = !registerMode),
                  child: Text(
                    registerMode
                        ? 'Already have an account? Login'
                        : 'Create new account',
                    style: const TextStyle(color: kOrange),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void submit() {
    widget.onLogin(
      name: registerMode ? nameController.text : 'Guest User',
      email: emailController.text,
    );
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: kOrange),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }
}
