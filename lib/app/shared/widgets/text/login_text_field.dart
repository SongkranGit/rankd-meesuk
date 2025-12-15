import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

class LoginTextField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final LoginInputType inputType;
  final String errorMessage;
  final VoidCallback onClearErrorMessage;

  const LoginTextField({
    Key? key,
    required this.label,
    required this.controller,
    required this.inputType,
    required this.errorMessage,
    required this.onClearErrorMessage,
  }) : super(key: key);

  @override
  _LoginTextFieldState createState() => _LoginTextFieldState();
}

class _LoginTextFieldState extends State<LoginTextField> {
  bool isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  getInputType() {
    switch (widget.inputType) {
      case LoginInputType.Password:
        return TextInputType.visiblePassword;
      default:
        return TextInputType.text;
    }
  }

  Widget getSuffixIcon() {
    if (widget.inputType == LoginInputType.Password) {
      return IconButton(
          icon: !isPasswordVisible ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
          onPressed: () {
            setState(() {
              isPasswordVisible = !isPasswordVisible;
            });
          });
    } else {
      return const Opacity(opacity: 0, child: Icon(Icons.phone));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        margin: EdgeInsets.only(left: 5),
        alignment: Alignment.centerLeft,
        child: Text(
          widget.label,
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
      Container(
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 1,
              blurRadius: 3,
            ),
          ],
        ),
        child: TextFormField(
          controller: widget.controller,
          keyboardType: getInputType(),
          obscureText: widget.inputType == LoginInputType.Password && !isPasswordVisible,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.all(12.0),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.0),
              borderSide: BorderSide.none,
            ),
            suffixIcon: getSuffixIcon(),
          ),
          textAlign: TextAlign.start,
          onChanged: (value) {
            if (value.isNotEmpty) {
              widget.onClearErrorMessage();
            }
          },
          maxLines: 1,
        ),
      ),
      widget.errorMessage.isNotEmpty
          ? Container(
              margin: EdgeInsets.only(left: 5),
              alignment: Alignment.centerLeft,
              child: Text(widget.errorMessage,
                  style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, color: Colors.red)),
            )
          : SizedBox()
    ]);
  }
}

enum LoginInputType { Default, Email, Number, Password }
