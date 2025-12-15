import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

import 'input_validator.dart';

enum XInputType {
  Default,
  Email,
  Number,
  Decimal,
  Password,
  ConfirmPassword,
  PhoneNumber,
  IdCardNumber,
}

class XTextFormField extends StatefulWidget {
  final XInputType inputType;
  final TextEditingController controller;
  final bool? isRequired;
  final String? label;
  final int? maxLength;
  final double? cornerRadius;
  final Color? themeColor;
  final int? maxLine;
  final FormFieldSetter<String>? onValueChanged;
  final FormFieldValidator<String>? validator;
  final String? hintText;
  final Color? hintTextColor;
  final TextAlign? textAlign;
  final double? fontSize;
  final double? hintFontSize;
  final double? labelFontSize;
  final double? errorFontSize;
  final FocusNode? focusNode;
  final bool isHideErrorText;
  final bool isHideCounterText;
  final int? lengthLimitingTextInput;
  final Color? fontColor;
  final FontWeight? fontWeight;
  final double? contentPadding;
  final double? contentPaddingVertical;
  final double? contentPaddingHorizontal;
  final TextInputFormatter? inputFormatter;
  final bool? enabled;
  final String? initialValue;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? validValue;
  final String? errValidateMessage;
  final VoidCallback? onEditingComplete;
  final Color? borderColor;
  final Color? fillColor;
  final bool? readOnly;
  final bool? showPrefixIcon;
  final bool? showSuffixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final bool? showCounterText;

  const XTextFormField({
    Key? key,
    required this.controller,
    required this.inputType,
    this.isRequired,
    this.label,
    this.maxLength,
    this.cornerRadius = ThemeConfig.borderRadius,
    this.themeColor,
    this.maxLine,
    this.onValueChanged,
    this.validator,
    this.hintText,
    this.textAlign = TextAlign.start,
    this.fontSize = 14,
    this.hintFontSize = 14,
    this.labelFontSize,
    this.focusNode,
    this.isHideErrorText = false,
    this.isHideCounterText = false,
    this.lengthLimitingTextInput,
    this.fontColor,
    this.fontWeight,
    this.contentPadding,
    this.inputFormatter,
    this.enabled = true,
    this.initialValue,
    this.suffixIcon,
    this.prefixIcon,
    this.validValue,
    this.errValidateMessage,
    this.onEditingComplete,
    this.borderColor,
    this.hintTextColor,
    this.fillColor,
    this.readOnly,
    this.showPrefixIcon,
    this.showSuffixIcon,
    this.inputFormatters,
    this.contentPaddingVertical,
    this.contentPaddingHorizontal,
    this.showCounterText,
    this.errorFontSize,
  }) : super(key: key);

  @override
  _XTextFormFieldState createState() => _XTextFormFieldState();
}

class _XTextFormFieldState extends State<XTextFormField> {
  bool isPasswordVisible = false;
  bool isValidate = true;
  String validationMessage = '';
  int oldTextSize = 0;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null) {
      widget.controller.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<TextInputFormatter>? inputFormatters = (widget.isRequired != null && widget.isRequired!)
        ? [widget.inputFormatter ?? LengthLimitingTextInputFormatter(widget.lengthLimitingTextInput)]
        : [];
    return Column(
      children: [
        widget.label != null
            ? Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                      text: widget.label,
                      style: GoogleFonts.kanit(
                        color: ThemeConfig.primaryTextColor,
                        fontSize: widget.labelFontSize ?? 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      children: widget.isRequired != null && widget.isRequired!
                          ? [TextSpan(text: ' *', style: GoogleFonts.kanit(color: Colors.red))]
                          : []),
                ),
              )
            : const SizedBox(),
        if (widget.label != null) ...{const SizedBox(height: 3)},
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          enabled: widget.enabled,
          controller: widget.controller,
          focusNode: widget.focusNode,
          keyboardType: getInputType(),
          inputFormatters: widget.inputFormatters ?? inputFormatters,
          readOnly: widget.readOnly ?? false,
          obscureText: (widget.inputType == XInputType.Password || widget.inputType == XInputType.ConfirmPassword) &&
              !isPasswordVisible,
          decoration: InputDecoration(
            errorText: isValidate ? null : widget.errValidateMessage ?? '',
            // counterText: "",
            isDense: true,
            contentPadding: (widget.contentPaddingHorizontal == null && widget.contentPaddingVertical == null)
                ? EdgeInsets.all(widget.contentPadding ?? 14.0)
                : EdgeInsets.symmetric(
                    vertical: widget.contentPaddingVertical ?? 14, horizontal: widget.contentPaddingHorizontal ?? 14),
            filled: true,
            fillColor: widget.fillColor ?? Colors.white,
            errorMaxLines: 1,
            errorStyle: widget.isHideErrorText
                ? const TextStyle(color: Colors.transparent, fontSize: 0, height: 0)
                : GoogleFonts.kanit(fontSize: widget.errorFontSize?.sp ?? 12.sp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.cornerRadius!),
              borderSide: BorderSide(
                  color: widget.borderColor ?? ThemeConfig.borderColor, width: widget.borderColor != null ? 1.0 : 0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.cornerRadius!),
              borderSide: BorderSide(
                  color: widget.borderColor ?? ThemeConfig.borderColor, width: widget.borderColor != null ? 1.0 : 0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.cornerRadius!),
              borderSide: BorderSide(
                  color: widget.borderColor ?? ThemeConfig.borderColor, width: widget.borderColor != null ? 1.0 : 0),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.cornerRadius!),
              borderSide: const BorderSide(color: Colors.red, width: 1.0),
            ),
            prefixIcon: getPrefixIcon(context),
            suffixIcon: widget.suffixIcon ?? getSuffixIcon(),
            hintText: widget.hintText,
            hintStyle: GoogleFonts.kanit(
              fontSize: widget.hintFontSize?.sp,
              color: widget.hintTextColor ?? ThemeConfig.hintColor,
            ),
          ),
          textAlign: widget.textAlign!,
          maxLines: widget.maxLine ?? 1,
          maxLength: widget.maxLength,
          style: GoogleFonts.kanit(
              fontSize: widget.fontSize?.sp,
              color: widget.fontColor ?? ThemeConfig.primaryTextColor,
              fontWeight: widget.fontWeight ?? FontWeight.normal),
          buildCounter: (context, {required int currentLength, required int? maxLength, required bool isFocused}) {
            if (widget.showCounterText != null && widget.showCounterText!) {
              return Text(
                '$currentLength / $maxLength',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              );
            }
            return null;
          },
          validator: (value) {
            if (widget.validValue != null) {
              return widget.validValue!.isNotEmpty && widget.validValue! == value ? null : 'Invalid Value';
            }
            if (widget.validator != null) {
              return widget.validator!(value);
            }
            return validateField(value!);
          },
          onChanged: (value) {
            if (widget.onValueChanged != null) {
              widget.onValueChanged!(value);
            }
          },
          onEditingComplete: () {
            if (widget.onEditingComplete != null) {
              widget.onEditingComplete!();
            }
          },
        )
      ],
    );
  }

  OutlineInputBorder getBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(widget.cornerRadius ?? 12.0)),
      borderSide: BorderSide(width: 2, color: widget.themeColor ?? Theme.of(context).primaryColor),
      gapPadding: 2,
    );
  }

  getInputType() {
    switch (widget.inputType) {
      case XInputType.Default:
        return TextInputType.text;
      case XInputType.Email:
        return TextInputType.emailAddress;
      case XInputType.Number:
      case XInputType.Decimal:
        return const TextInputType.numberWithOptions(decimal: true);
      default:
        return TextInputType.text;
    }
  }

  Widget? getPrefixIcon(BuildContext context) {
    if (widget.inputType == XInputType.Email && widget.showPrefixIcon == true) {
      return Icon(Icons.email, size: 18.h, color: Colors.grey);
    } else {
      return widget.prefixIcon;
    }
  }

  Widget? getSuffixIcon() {
    if (widget.inputType == XInputType.Password || widget.inputType == XInputType.ConfirmPassword) {
      return IconButton(
          icon: !isPasswordVisible ? Icon(Icons.visibility_off, size: 18.h) : Icon(Icons.visibility, size: 18.h),
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          });
    } else {
      return widget.suffixIcon;
    }
  }

  String? validateField(String textFieldValue) {
    if (widget.isRequired != null && widget.isRequired!) {
      var errMassage = InputValidator.validateEmpty(textFieldValue);
      if (errMassage != null) {
        return errMassage;
      }
    }

    if (widget.isRequired != null && !widget.isRequired! && textFieldValue.isEmpty) {
      return null;
    }

    switch (widget.inputType) {
      case XInputType.Email:
        return InputValidator.validateEmail(textFieldValue);
      case XInputType.Number:
        return InputValidator.validateIsNumber(textFieldValue);
      case XInputType.Decimal:
        return InputValidator.validateIsDecimal(textFieldValue);
      case XInputType.Password:
        return InputValidator.validatePasswordPattern(textFieldValue);
      case XInputType.ConfirmPassword:
        return InputValidator.validatePasswordPattern(textFieldValue);
      case XInputType.IdCardNumber:
        return InputValidator.validateIdCard(textFieldValue);
      case XInputType.PhoneNumber:
        return InputValidator.validatePhoneNumber(textFieldValue);
      default:
        break;
    }
    return null;
  }
}
