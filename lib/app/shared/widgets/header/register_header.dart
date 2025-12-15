import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rankdmeesuk/gen/assets.gen.dart';

class RegisterHeader extends StatelessWidget {
  final VoidCallback onPressQrcode;
  const RegisterHeader({super.key, required this.onPressQrcode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 50.h, left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 50,
                child: Image.asset(Assets.images.rankdLogoLarge.path),
              ),
              SizedBox(width: 10),
              Container(
                height: 20,
                child: Image.asset(Assets.images.rankdLogoLargeText.path),
              )
            ],
          ),
          GestureDetector(
            onTap: () {
              onPressQrcode();
            },
            child: SvgPicture.asset(Assets.icons.iconQrcode),
          )
        ],
      ),
    );
  }
}
