
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

InputDecoration crmDecoration({String? hint, Widget? prefix}) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(4), borderSide: BorderSide(color: color));
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.muted),
    prefixIcon: prefix,
    filled: true,
    fillColor: const Color(0xFFFAFCFE),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: border(AppColors.fieldBorder),
    focusedBorder: border(AppColors.link),
    errorBorder: border(Colors.red),
    focusedErrorBorder: border(Colors.red),
  );
}

/// Label (with red * when required) above any input.
class Labeled extends StatelessWidget {
  final String label;
  final bool required;
  final Widget child;
  const Labeled({super.key, required this.label, required this.child, this.required = false});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(text: label, children: [
            if (required) const TextSpan(text: '*', style: TextStyle(color: Colors.red)),
          ]),
          style: const TextStyle(fontSize: 15, color: AppColors.subtitle),
        ),
        const SizedBox(height: 6),
        child,
      ],
    ),
  );
}

class CrmTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboard;
  final bool required;
  final Widget? prefix;
  final int maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? formatters;
  final FormFieldValidator<String>? validator;

  const CrmTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.keyboard,
    this.required = false,
    this.prefix,
    this.maxLines = 1,
    this.maxLength,
    this.formatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) => Labeled(
    label: label,
    required: required,
    child: TextFormField(
      controller: controller,
      keyboardType: keyboard,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: formatters,
      validator: validator,
      decoration: crmDecoration(hint: hint, prefix: prefix),
    ),
  );
}

class CrmDropdown extends StatelessWidget {
  final String label, hint;
  final String? value;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final bool required, clearable;

  const CrmDropdown({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.hint = 'Select',
    this.required = false,
    this.clearable = false,
  });

  @override
  Widget build(BuildContext context) => Labeled(
    label: label,
    required: required,
    child: FormField<String>(
      validator: (_) => required && value == null ? 'Please select $label' : null,
      builder: (field) => InputDecorator(
        decoration: crmDecoration().copyWith(errorText: field.errorText),
        child: Row(
          children: [
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: value,
                  isDense: true,
                  isExpanded: true,
                  hint: Text(hint),
                  items: [
                    for (final o in options) DropdownMenuItem(value: o, child: Text(o)),
                  ],
                  onChanged: (v) {
                    onChanged(v);
                    field.didChange(v);
                  },
                ),
              ),
            ),
            if (clearable && value != null)
              GestureDetector(
                onTap: () => onChanged(null),
                child: const Icon(Icons.close, size: 20, color: AppColors.subtitle),
              ),
          ],
        ),
      ),
    ),
  );
}