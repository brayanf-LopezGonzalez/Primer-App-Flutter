import 'package:flutter/widgets.dart';

import '../components/button.dart';
import '../components/input.dart';
import '../components/checkbox.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _statusMessage;
  bool _statusIsError = false;
  bool _acceptedTerms = false;

  final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    setState(() {
      _nameError = name.isEmpty ? 'Ingresa tu nombre completo' : null;
      _emailError = email.isEmpty
          ? 'Ingresa tu correo electrónico'
          : (!_emailRegex.hasMatch(email)
                ? 'Correo electrónico inválido'
                : null);
      _passwordError = password.length < 8 ? 'Mínimo 8 caracteres' : null;
      _confirmPasswordError = confirmPassword != password
          ? 'Las contraseñas no coinciden'
          : null;

      final hasErrors =
          _nameError != null ||
          _emailError != null ||
          _passwordError != null ||
          _confirmPasswordError != null;

      if (hasErrors) {
        _statusMessage = 'Revisa los campos marcados antes de continuar';
        _statusIsError = true;
      } else if (!_acceptedTerms) {
        _statusMessage = 'Debes aceptar los Términos de Servicio';
        _statusIsError = true;
      } else {
        _statusMessage = 'Cuenta creada exitosamente';
        _statusIsError = false;
        // TODO: lógica real de registro (backend)
      }
    });
  }

  void _handleLoginNavigation() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Crea tu cuenta', style: AppTextStyles.headlineLg),
              const SizedBox(height: 8),
              Text(
                'Únete para una experiencia de compra personalizada y seguimiento en tiempo real de tus pedidos.',
                style: AppTextStyles.bodyMd,
              ),
              const SizedBox(height: 24),

              Input(
                label: 'Nombre completo',
                placeholder: 'Ej. Elena Rostova',
                controller: _nameController,
                errorText: _nameError,
                onChanged: (_) => setState(() => _nameError = null),
              ),
              const SizedBox(height: 16),
              Input(
                label: 'Correo electrónico',
                placeholder: 'nombre@ejemplo.com',
                keyboardType: TextInputType.emailAddress,
                controller: _emailController,
                errorText: _emailError,
                onChanged: (_) => setState(() => _emailError = null),
              ),
              const SizedBox(height: 16),
              Input(
                label: 'Teléfono móvil',
                placeholder: '+34 612 345 678',
                keyboardType: TextInputType.phone,
                controller: _phoneController,
              ),
              const SizedBox(height: 16),
              Input(
                label: 'Contraseña',
                placeholder: 'Mínimo 8 caracteres',
                isPassword: true,
                controller: _passwordController,
                errorText: _passwordError,
                onChanged: (_) => setState(() => _passwordError = null),
              ),
              const SizedBox(height: 16),
              Input(
                label: 'Confirmar contraseña',
                placeholder: 'Repite la clave',
                isPassword: true,
                controller: _confirmPasswordController,
                errorText: _confirmPasswordError,
                onChanged: (_) => setState(() => _confirmPasswordError = null),
              ),
              const SizedBox(height: 16),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppCheckbox(
                    value: _acceptedTerms,
                    onChanged: (value) =>
                        setState(() => _acceptedTerms = value),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Acepto los Términos de Servicio y la Política de Privacidad.',
                      style: AppTextStyles.bodyMd,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              Button(text: 'Crear cuenta', onPressed: _handleRegister),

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

              const SizedBox(height: 24),
              GestureDetector(
                onTap: _handleLoginNavigation,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTextStyles.bodyMd,
                    children: [
                      const TextSpan(text: '¿Ya tienes una cuenta? '),
                      TextSpan(
                        text: 'Inicia sesión',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
