import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rankdmeesuk/app/config/theme_config.dart';

class MenuHomeButton extends StatefulWidget {
  final String menuName;
  final VoidCallback onTaped;
  MenuHomeButton({Key? key, required this.menuName, required this.onTaped}) : super(key: key);

  @override
  _MenuHomeButtonState createState() {
    return _MenuHomeButtonState();
  }
}

class _MenuHomeButtonState extends State<MenuHomeButton> {
  bool isTapped = false;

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
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            isTapped = !isTapped;
          });
          widget.onTaped();
        },
        child: Container(
          height: 100.h,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: isTapped ? Colors.orange[200] : ThemeConfig.primaryColor, borderRadius: BorderRadius.circular(10)),
          child: Center(
              child: Text(widget.menuName,
                  style: TextStyle(fontFamily: ThemeConfig.PROMPT_REGULAR, fontSize: 16.sp, color: Colors.white))),
        ),
      ),
    );
  }
}
