import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';
import 'package:rankdmeesuk/app/shared/utils/validation_util.dart';

enum XInputType { Default, Email, Number, Password, ConfirmPassword }

class XTextFormField extends StatefulWidget {
  final XInputType inputType;
  final TextEditingController controller;
  final bool? isRequired;
  final String? errorMessage;
  final String? label;
  final int? maxLength;
  final double? cornerRadius;
  final Color? themeColor;
  final int? maxLine;
  final FormFieldSetter<String>? onValueChanged;
  final FormFieldValidator<String>? validator;
  final bool? isCustomValidate;
  final String? hintText;
  final TextAlign? textAlign;
  final double? fontSize;
  final TextInputFormatter? inputFormatter;
  final int? lengthLimitingTextInput;

  const XTextFormField(
      {Key? key,
      required this.controller,
      required this.inputType,
      this.isRequired,
      this.label,
      this.errorMessage,
      this.maxLength,
      this.cornerRadius = 5,
      this.themeColor,
      this.maxLine,
      this.onValueChanged,
      this.validator,
      this.isCustomValidate,
      this.hintText,
      this.textAlign = TextAlign.start,
      this.fontSize = 14,
      this.inputFormatter,
      this.lengthLimitingTextInput})
      : super(key: key);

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
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.isRequired != null && widget.label!.isNotEmpty
            ? Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                      text: widget.label,
                      style: TextStyle(
                          color: Colors.black, fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: widget.fontSize?.sp),
                      children: widget.isRequired != null && widget.isRequired!
                          ? [TextSpan(text: ' *', style: TextStyle(color: Colors.red))]
                          : []),
                ))
            : SizedBox(),
        widget.isRequired != null ? Divider(height: 3) : SizedBox(),
        TextFormField(
          controller: widget.controller,
          keyboardType: getInputType(),
          inputFormatters: [widget.inputFormatter ?? LengthLimitingTextInputFormatter(widget.lengthLimitingTextInput)],
          obscureText: (widget.inputType == XInputType.Password || widget.inputType == XInputType.ConfirmPassword) &&
              !isPasswordVisible,
          decoration: InputDecoration(
              errorText: isValidate ? null : validationMessage,
              isDense: true,
              contentPadding: EdgeInsets.fromLTRB(10, 10, 10, 10),
              filled: true,
              fillColor: Colors.white,
              errorStyle: TextStyle(fontSize: 12, fontFamily: ThemeConfig.PROMPT_REGULAR),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.cornerRadius!),
                borderSide: BorderSide(color: ThemeConfig.borderColor, width: 1.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.cornerRadius!),
                borderSide: BorderSide(color: ThemeConfig.borderColor, width: 1.0),
              ),
              suffixIcon: getSuffixIcon(),
              hintText: widget.hintText,
              hintStyle: TextStyle(
                fontSize: widget.fontSize?.sp,
                fontFamily: ThemeConfig.PROMPT_REGULAR,
              )),
          textAlign: widget.textAlign!,
          maxLines: widget.maxLine ?? 1,
          maxLength: widget.maxLength,
          validator: (value) {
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
        return TextInputType.numberWithOptions(decimal: true);
      default:
        return TextInputType.text;
    }
  }

  Widget? getSuffixIcon() {
    if (widget.inputType == XInputType.Password || widget.inputType == XInputType.ConfirmPassword) {
      return IconButton(
          icon: !isPasswordVisible ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          });
    } else {
      return null;
    }
  }

  String? validateField(String textFieldValue) {
    if ((widget.isRequired != null && widget.isRequired!) && textFieldValue.isEmpty) {
      return 'กรุณาระบุ${widget.label}';
    }

    switch (widget.inputType) {
      case XInputType.Default:
        break;
      case XInputType.Email:
        break;
      case XInputType.Number:
        break;
      case XInputType.Password:
        return ValidationUtil.validatePasswordPattern(textFieldValue);
      default:
        break;
    }

    return null;
  }
}
