import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Premium branded text field.
///
/// Features:
/// - Floating label with gold tint when focused
/// - Custom icon tinting
/// - Error / helper text
/// - Password toggle built-in
/// - Multiline support
/// - Input formatters
class AppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? helper;
  final String? errorText;
  final IconData? prefixIcon;
  final Widget? suffix;
  final bool obscureText;
  final bool showPasswordToggle;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final bool readOnly;
  final bool enabled;
  final int? maxLines;
  final int? maxLength;
  final FocusNode? focusNode;
  final bool autofocus;

  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.helper,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.obscureText = false,
    this.showPasswordToggle = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.inputFormatters,
    this.onChanged,
    this.onTap,
    this.validator,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.focusNode,
    this.autofocus = false,
  });

  const AppTextField.password({
    super.key,
    this.controller,
    this.label = 'Senha',
    this.hint,
    this.helper,
    this.errorText,
    this.suffix,
    this.onChanged,
    this.onTap,
    this.validator,
    this.focusNode,
    this.autofocus = false,
  })  : prefixIcon = Icons.lock_outline_rounded,
        obscureText = true,
        showPasswordToggle = true,
        keyboardType = TextInputType.visiblePassword,
        textInputAction = TextInputAction.done,
        inputFormatters = null,
        readOnly = false,
        enabled = true,
        maxLines = 1,
        maxLength = null;

  const AppTextField.email({
    super.key,
    this.controller,
    this.label = 'E-mail',
    this.hint = 'seu@email.com',
    this.helper,
    this.errorText,
    this.suffix,
    this.onChanged,
    this.onTap,
    this.validator,
    this.focusNode,
    this.autofocus = false,
  })  : prefixIcon = Icons.mail_outline_rounded,
        obscureText = false,
        showPasswordToggle = false,
        keyboardType = TextInputType.emailAddress,
        textInputAction = TextInputAction.next,
        inputFormatters = null,
        readOnly = false,
        enabled = true,
        maxLines = 1,
        maxLength = null;

  const AppTextField.phone({
    super.key,
    this.controller,
    this.label = 'Telefone',
    this.hint = '(11) 99999-9999',
    this.helper,
    this.errorText,
    this.suffix,
    this.onChanged,
    this.onTap,
    this.validator,
    this.focusNode,
    this.inputFormatters,
    this.autofocus = false,
  })  : prefixIcon = Icons.phone_outlined,
        obscureText = false,
        showPasswordToggle = false,
        keyboardType = TextInputType.phone,
        textInputAction = TextInputAction.next,
        readOnly = false,
        enabled = true,
        maxLines = 1,
        maxLength = null;

  const AppTextField.multiline({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.helper,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.maxLines = 4,
    this.maxLength,
    this.onChanged,
    this.onTap,
    this.validator,
    this.focusNode,
    this.autofocus = false,
  })  : obscureText = false,
        showPasswordToggle = false,
        keyboardType = TextInputType.multiline,
        textInputAction = TextInputAction.newline,
        inputFormatters = null,
        readOnly = false,
        enabled = true;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _isFocused = f),
      child: TextFormField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        obscureText: _obscure,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        inputFormatters: widget.inputFormatters,
        onChanged: widget.onChanged,
        onTap: widget.onTap,
        validator: widget.validator,
        readOnly: widget.readOnly,
        enabled: widget.enabled,
        maxLines: widget.obscureText ? 1 : widget.maxLines,
        maxLength: widget.maxLength,
        autofocus: widget.autofocus,
        style: AppTextStyles.bodyLarge.copyWith(
          color: widget.enabled
              ? AppColors.textPrimary
              : AppColors.textDisabled,
          height: 1.0,
        ),
        cursorColor: AppColors.primary,
        cursorWidth: 1.5,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hint,
          helperText: widget.helper,
          errorText: widget.errorText,
          counterText: '',
          prefixIcon: widget.prefixIcon != null
              ? _PrefixIcon(icon: widget.prefixIcon!, isFocused: _isFocused)
              : null,
          suffixIcon: _buildSuffix(),
          filled: true,
          fillColor: widget.enabled
              ? (_isFocused
                  ? AppColors.surfaceGold.withValues(alpha: 0.6)
                  : AppColors.surfaceElevated)
              : AppColors.surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceMd,
            vertical: 16,
          ),
          border: _border(AppColors.border),
          enabledBorder: _border(AppColors.border),
          focusedBorder: _border(AppColors.primary,
              width: AppDimensions.borderNormal),
          errorBorder: _border(AppColors.error,
              width: AppDimensions.borderNormal),
          focusedErrorBorder: _border(AppColors.error,
              width: AppDimensions.borderMedium),
          disabledBorder: _border(AppColors.divider),
          hintStyle: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.textDisabled, height: 1.0),
          labelStyle: AppTextStyles.bodyMedium
              .copyWith(color: AppColors.textSecondary, height: 1.0),
          floatingLabelStyle:
              AppTextStyles.goldLabel.copyWith(fontSize: 11),
          errorStyle: AppTextStyles.caption
              .copyWith(color: AppColors.error),
          helperStyle: AppTextStyles.caption,
        ),
      ),
    );
  }

  Widget? _buildSuffix() {
    if (widget.showPasswordToggle) {
      return IconButton(
        icon: Icon(
          _obscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          size: AppDimensions.iconSm,
          color: _isFocused ? AppColors.primary : AppColors.textDisabled,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      );
    }
    return widget.suffix;
  }

  OutlineInputBorder _border(Color color,
      {double width = AppDimensions.borderThin}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}

class _PrefixIcon extends StatelessWidget {
  final IconData icon;
  final bool isFocused;
  const _PrefixIcon({required this.icon, required this.isFocused});

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Icon(
          icon,
          key: ValueKey(isFocused),
          color: isFocused ? AppColors.primary : AppColors.textDisabled,
          size: AppDimensions.iconSm,
        ),
      );
}
