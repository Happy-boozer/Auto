import 'package:flutter/material.dart';

enum InputFieldType { fullName, email, password, confirmPassword }

class CustomTextFieldFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;
  final TextEditingController? confirmController; // для подтверждения пароля
  final TextInputAction textInputAction;
  final VoidCallback? onFieldSubmitted;

  const CustomTextFieldFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.confirmController,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
  });

  @override
  State<CustomTextFieldFormField> createState() =>
      _CustomTextFieldFormFieldState();
}

class _CustomTextFieldFormFieldState extends State<CustomTextFieldFormField> {
  bool _hidePassword = true;

  bool get _isPassword =>
      widget.inputType == InputFieldType.password ||
          widget.inputType == InputFieldType.confirmPassword;

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Поле не может быть пустым";
    }

    switch (widget.inputType) {
      case InputFieldType.fullName:
      // только буквы (рус/лат) и пробелы
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value.trim())) {
          return "Имя должно содержать только буквы и пробелы";
        }
        return null;

      case InputFieldType.email:
      // корректный формат: текст@текст.домен
        final reg = RegExp(r'^[\w\.\-]+@[\w\-]+\.[A-Za-z]{2,}$');
        if (!reg.hasMatch(value.trim())) {
          return "Введите корректный email";
        }
        return null;

      case InputFieldType.password:
      // не менее 6 символов, буквы, цифры и символы (+, _, -)
        if (value.length < 6) {
          return "Пароль должен быть не менее 6 символов";
        }
        final hasLetter = RegExp(r'[A-Za-zА-Яа-я]').hasMatch(value);
        final hasDigit = RegExp(r'\d').hasMatch(value);
        final hasSpecial = RegExp(r'[+_\-]').hasMatch(value);
        if (!hasLetter || !hasDigit || !hasSpecial) {
          return "Пароль должен содержать буквы, цифры и символы (+, _, -)";
        }
        return null;

      case InputFieldType.confirmPassword:
        if (value != widget.confirmController?.text) {
          return "Пароли не совпадают";
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: (_) {
        if (widget.onFieldSubmitted != null) {
          widget.onFieldSubmitted!();
        } else {
          FocusScope.of(context).nextFocus();
        }
      },
      style: const TextStyle(
        color: Color(0xFF192252),
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        labelText: widget.labelText,
        labelStyle: const TextStyle(
          color: Color(0xFF424F7B),
          fontSize: 16,
        ),
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: _isPassword
            ? IconButton(
          icon: Icon(
            _hidePassword ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() => _hidePassword = !_hidePassword);
          },
        )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFF424F7B),
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFF424F7B),
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      validator: _validator,
    );
  }
}