import 'package:flutter/material.dart';

class AgeWeightCostumeWidget extends StatelessWidget {
  const AgeWeightCostumeWidget({
    super.key,
    required this.title,
    required this.value,
    this.addonPressed,
    this.removeonPressed,
    required this.heroTag1,
    required this.heroTag2,
  });
  final String title;
  final int value;
  final void Function()? addonPressed;
  final void Function()? removeonPressed;
  final String heroTag1;
  final String heroTag2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff24263B),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Color(0xff8B8C9E),
            ),
          ),
          SizedBox(height: 20),
          Text(
            value.toString(),

            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: Color(0xffFFFFFF),
            ),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                heroTag: heroTag1,
                backgroundColor: Color(0xff8B8C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: addonPressed,
                child: Icon(Icons.add, color: Color(0xffFFFFFF)),
              ),
              SizedBox(width: 42),
              FloatingActionButton(
                heroTag: heroTag2,
                backgroundColor: Color(0xff8B8C9E),
                elevation: 10,
                shape: CircleBorder(),
                onPressed: removeonPressed,
                child: Icon(Icons.remove, color: Color(0xffFFFFFF)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
