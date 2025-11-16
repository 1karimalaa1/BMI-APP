import 'package:flutter/material.dart';

class CustomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff24263B),
      centerTitle: true,
      shadowColor: Color(0xff000000),
      elevation: 10,
      title: Text(
        "BMI Calculator",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xffFFFFFF),
        ),
      ),
      iconTheme: IconThemeData(color: Color(0xffFFFFFF)),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 50);
}
