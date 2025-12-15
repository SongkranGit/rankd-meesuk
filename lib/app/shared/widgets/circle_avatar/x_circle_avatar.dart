import 'package:flutter/material.dart';

class XCircleAvatar extends StatelessWidget {
  final String? image;
  final double minRadius;
  final double maxRadius;

  const XCircleAvatar(
      {Key? key,
      required this.image,
      required this.minRadius,
      required this.maxRadius})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(1.0),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            blurRadius: 1,
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            offset: Offset(0, 1),
          )
        ],
      ),
      child: CircleAvatar(
        minRadius: minRadius + 1,
        maxRadius: maxRadius + 1,
        backgroundColor: Colors.white,
        child: CircleAvatar(
          minRadius: minRadius,
          maxRadius: maxRadius,
          backgroundColor: Colors.transparent,
          backgroundImage: image != null && image != ""
              ? Image.network(
                  image!,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset("assets/images/my_hero_active.png"),
                ).image
              : Image.asset("assets/images/my_hero_active.png").image,
        ),
      ),
    );
  }
}
