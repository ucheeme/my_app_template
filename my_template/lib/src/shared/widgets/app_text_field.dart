import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_template/src/core/constants/app_spacings.dart';
import 'package:my_template/src/core/theme/app_colors.dart';
import 'package:my_template/src/core/util/app_text_style.dart';

/// A common text input field used throughout the app.
class AppTextField extends StatefulWidget {
  const AppTextField({
    this.label,
    this.inlineLabel,
    this.inlineLabelStyle,
    this.obscureText,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.controller,
    this.validator,
    this.clearButtonEnabled = false,
    this.enable = true,
    this.onChanged,
    this.onTap,
    this.inputFormatter,
    this.prefixIcon,
    this.suffixIcon,
    this.labelTextStyle,
    this.style,
    this.errorWidget,
    this.maxLines = 1,
    this.maxLength,
    this.fillColor,
    this.readOnly,
    this.hintText,
    this.hintTextStyle,
    this.disabledBorder = false,
    this.textAlign,
    this.contentPadding,
    super.key, this.focusNode, this.borderColor,
  });

  final String? label;
  final String? hintText;
  final String? inlineLabel;
  final TextStyle? inlineLabelStyle;
  final TextStyle? hintTextStyle;
  final bool? obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final TextEditingController? controller;
  final FormFieldValidator<String?>? validator;
  final bool clearButtonEnabled;
  final bool enable;
  final List<TextInputFormatter>? inputFormatter;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextStyle? labelTextStyle;
  final TextStyle? style;
  final Widget? errorWidget;
  final int? maxLines;
  final int? maxLength;
  final Color? fillColor;
  final Color? borderColor;
  final FocusNode? focusNode;
  final bool? readOnly;
  final bool disabledBorder;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? contentPadding;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  TextEditingController? _controller;
  final FocusNode _focusNode = FocusNode();
  bool _hiddenText = false;

  @override
  void initState() {
    _hiddenText = widget.obscureText == true;
    _controller = widget.controller ?? TextEditingController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isDarkMode = theme.brightness == Brightness.dark;

    final label = Column(
      children: [
        Text(widget.label ?? '',
            style: widget.labelTextStyle ?? AppTextStyles.body.body3(context)),
        AppSpacing.setVerticalSpace(4),
      ],
    );

    Widget? suffixWidget;

    if (widget.obscureText != null) {
      suffixWidget = IconButton(
        onPressed: () {
          setState(() {
            _hiddenText = !_hiddenText;
          });
        },
        icon: _hiddenText
            ? Icon(Icons.visibility)
            : Icon(Icons.visibility_off),
      );
    } else if (widget.clearButtonEnabled && _controller?.text != '') {
      suffixWidget = TextButton(
        child: Text(
          'Clear',
        ),
        onPressed: () {
          _controller?.clear();
          _focusNode.requestFocus();
          setState(() {});
        },
      );
    }

    final decoration = InputDecoration(
      labelText: widget.inlineLabel,
      prefixIcon: widget.prefixIcon,
      fillColor: widget.fillColor,
      filled: true,
      hintText: widget.hintText,
     hintStyle:widget.hintTextStyle ?? AppTextStyles.body.body1(context),
      floatingLabelStyle: AppTextStyles.body.body3(context),
      prefixIconConstraints: BoxConstraints(maxHeight: 40),
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      suffixIcon: widget.suffixIcon ?? suffixWidget,
      contentPadding:widget.contentPadding?? EdgeInsets.all(12),
      
      labelStyle: widget.inlineLabelStyle ?? AppTextStyles.body.body1(context),
      error: widget.errorWidget,
      errorStyle: AppTextStyles.body.body3(context).copyWith(
            color: AppColors.surfaceLight.surfaceError,
          ),
      border: widget.disabledBorder? null:OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: widget.disabledBorder?  BorderSide.none:  BorderSide(
          color: widget.borderColor ?? (!isDarkMode
              ? AppColors.surfaceLight.surfaceError
              : AppColors.surfaceDark.textIconLower),
          width: 1,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: widget.disabledBorder?  BorderSide.none:  BorderSide(
          color: !isDarkMode
              ? AppColors.surfaceLight.surfaceForeground
              : AppColors.surfaceLight.surfaceForeground,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: widget.disabledBorder?  BorderSide.none:  BorderSide(
          color: widget.borderColor ?? (!isDarkMode
              ? AppColors.surfaceLight.textIconLower
              : AppColors.surfaceDark.textIconLower),
        ),
      ),
      focusedBorder:  OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: widget.disabledBorder?  BorderSide.none:  BorderSide(
          color: widget.borderColor ?? (!isDarkMode
              ? AppColors.surfaceLight.textIconHigh
              : AppColors.surfaceDark.textIconHigh),
          width: 2,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) label,
        TextFormField(
          style: widget.style ??
              AppTextStyles.body.body1(context).copyWith(
                  color: !isDarkMode
                      ? AppColors.surfaceLight.textIconHigh
                      : AppColors.surfaceDark.textIconHigh),
                    
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          readOnly: widget.readOnly ?? false,
          onTap: widget.onTap,
          textAlign: widget.textAlign?? TextAlign.start,
          controller: _controller,
          focusNode: widget.focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: _hiddenText,
          enableSuggestions: false,
          autocorrect: false,
          enabled: widget.enable,
          decoration: decoration,
          validator: widget.validator,
          onFieldSubmitted: widget.onSubmitted,
          inputFormatters: widget.inputFormatter,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (value) {
            setState(() {});
            widget.onChanged?.call(value);
          },
        ),
      ],
    );
  }
}
