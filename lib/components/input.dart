import 'package:flutter/widgets.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class Input extends StatefulWidget {
  final String label;
  final String placeholder;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  const Input({
    super.key,
    required this.label,
    required this.controller,
    this.placeholder = '',
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.onChanged,
  });

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  final FocusNode _focusNode = FocusNode();
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
    _focusNode.addListener(() => setState(() {}));
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isFocused = _focusNode.hasFocus;
    final bool isEmpty = widget.controller.text.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            widget.label,
            style: AppTextStyles.bodyMd.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.errorText != null
                  ? const Color(0xFFBA1A1A) // color "error" de tu DESIGN.md
                  : (isFocused ? AppColors.primary : AppColors.border),
              width: isFocused || widget.errorText != null ? 1.5 : 1,
            ),
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              if (isEmpty)
                Text(
                  widget.placeholder,
                  style: AppTextStyles.bodyLg.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: EditableText(
                      controller: widget.controller,
                      focusNode: _focusNode,
                      obscureText: widget.isPassword && _obscure,
                      keyboardType: widget.keyboardType,
                      style: AppTextStyles.bodyLg.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      cursorColor: AppColors.primary,
                      backgroundCursorColor: AppColors.border,
                      onChanged: widget.onChanged,
                    ),
                  ),
                  if (widget.isPassword)
                    GestureDetector(
                      onTap: () => setState(() => _obscure = !_obscure),
                      child: Text(
                        _obscure ? '👁' : '🙈',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
