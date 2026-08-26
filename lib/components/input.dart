import 'package:flutter/widgets.dart';

class Input extends StatefulWidget {
  final String label;
  final String placeholder;
  final Color bgColor;
  final Color color;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;

  const Input({
    super.key,
    required this.label,
    required this.controller,
    this.placeholder = '',
    this.isPassword = false,
    this.color = const Color(0xFF000000),
    this.bgColor = const Color(0xFFFFFFFF),
    this.keyboardType = TextInputType.text,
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
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: widget.color,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: widget.bgColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isFocused
                  ? const Color(0xFF3333FF)
                  : const Color(0xFFE0E0E0),
              width: isFocused ? 1.5 : 1,
            ),
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              if (isEmpty)
                Text(
                  widget.placeholder,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFFAAAAAA),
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
                      style: TextStyle(fontSize: 16, color: widget.color),
                      cursorColor: const Color(0xFF3333FF),
                      backgroundCursorColor: const Color(0xFFAAAAAA),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (widget.isPassword)
                    GestureDetector(
                      onTap: () => setState(() => _obscure = !_obscure),
                      child: Text(
                        _obscure ? 'Mostrar' : 'Ocultar',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF3333FF),
                        ),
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
