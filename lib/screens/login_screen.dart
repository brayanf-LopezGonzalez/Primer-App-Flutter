import 'package:flutter/widgets.dart';

import '../components/button.dart';
import '../components/input.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;
  String? _statusMessage;
  bool _statusIsError = false;

  final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _emailError = email.isEmpty
          ? 'Ingresa tu correo electrónico'
          : (!_emailRegex.hasMatch(email)
                ? 'Correo electrónico inválido'
                : null);
      _passwordError = password.isEmpty ? 'Ingresa tu contraseña' : null;

      if (_emailError != null || _passwordError != null) {
        _statusMessage = 'Revisa los campos marcados antes de continuar';
        _statusIsError = true;
      } else {
        _statusMessage = 'Inicio de sesión exitoso';
        _statusIsError = false;
        // TODO: aquí va la lógica real de autenticación (backend)
      }
    });
  }

  void _clearEmailError(String _) {
    if (_emailError != null) setState(() => _emailError = null);
  }

  void _clearPasswordError(String _) {
    if (_passwordError != null) setState(() => _passwordError = null);
  }

  void _handleForgotPassword() {
    debugPrint('Recuperar contraseña');
  }

  void _handleRegisterNavigation() {
    Navigator.pushNamed(context, '/register');
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Bienvenido de nuevo', style: AppTextStyles.headlineLg),
              const SizedBox(height: 8),
              Text(
                'Inicia sesión para continuar tu experiencia',
                style: AppTextStyles.bodyMd,
              ),
              const SizedBox(height: 32),

              // Card blanca con el formulario
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Input(
                      label: 'Correo electrónico',
                      placeholder: 'correo@ejemplo.com',
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                      errorText: _emailError,
                      onChanged: _clearEmailError,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Contraseña',
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        GestureDetector(
                          onTap: _handleForgotPassword,
                          child: Text(
                            '¿Olvidaste tu contraseña?',
                            style: AppTextStyles.bodyMd.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Input(
                      label: '',
                      isPassword: true,
                      controller: _passwordController,
                      errorText: _passwordError,
                      onChanged: _clearPasswordError,
                    ),
                    const SizedBox(height: 24),
                    Button(text: 'Iniciar sesión', onPressed: _handleLogin),

                    if (_statusMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _statusMessage!,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMd.copyWith(
                          color: _statusIsError
                              ? const Color(0xFFBA1A1A)
                              : const Color(0xFF1E8E3E),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),
              GestureDetector(
                onTap: _handleRegisterNavigation,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTextStyles.bodyMd,
                    children: [
                      const TextSpan(text: '¿No tienes una cuenta? '),
                      TextSpan(
                        text: 'Regístrate',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Text('🔒', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cifrado de extremo a extremo',
                            style: AppTextStyles.bodyMd.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tus credenciales están protegidas por claves de hardware.',
                            style: AppTextStyles.bodyMd,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
