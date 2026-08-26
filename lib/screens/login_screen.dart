import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/components/button.dart';
import 'package:flutter_application_1/components/input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    debugPrint('Login: ${_emailController.text} / ${_passwordController.text}');
  }

  void _handleRegisterNavigation() {
    debugPrint('Ir a registro');
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFFFFFFF),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Iniciar sesión',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Input(
                label: 'Correo electrónico',
                placeholder: 'ejemplo@correo.com',
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
              ),
              const SizedBox(height: 16),
              Input(
                label: 'Contraseña',
                isPassword: true,
                controller: _passwordController,
              ),
              const SizedBox(height: 24),
              Button(text: 'Iniciar sesión', onPressed: _handleLogin),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _handleRegisterNavigation,
                child: const Center(
                  child: Text(
                    '¿No tienes cuenta? Regístrate',
                    style: TextStyle(fontSize: 14, color: Color(0xFF3333FF)),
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
