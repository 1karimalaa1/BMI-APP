import 'package:flutter/material.dart';

class GenderCustomeWidget extends StatelessWidget {
  const GenderCustomeWidget({
    super.key,
    required this.pathImage,
    required this.title,
    required this.isSelected,
    this.onTap,
  });
  final String pathImage;
  final String title;
  final bool isSelected;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? Color(0xff24263B) : Color(0xff333244),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(pathImage),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff8B8C9E),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
