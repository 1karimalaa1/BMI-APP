import 'package:bmi_app/widgets/age_weight_custome_widget.dart';
import 'package:bmi_app/widgets/custome_app_bar.dart';
import 'package:bmi_app/widgets/gender_custome_widget.dart';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 60;
  int age = 20;
  int weight = 60;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: CustomeAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 25,
          children: [
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  GenderCustomeWidget(
                    pathImage: "assets/icons/material-symbols_male.png",
                    title: "Male",
                    isSelected: isMale,
                    onTap: () {
                      isMale = true;
                      setState(() {});
                    },
                  ),
                  GenderCustomeWidget(
                    pathImage: "assets/icons/material-symbols_female.png",
                    title: 'Female',
                    isSelected: !isMale,
                    onTap: () {
                      isMale = false;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xff333244),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w300,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        text: height.round().toString(),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFFFFFF),
                        ),
                        children: [
                          TextSpan(
                            text: " cm",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Slider(
                      activeColor: Color(0xffE83D67),
                      inactiveColor: Color(0xffffffff),
                      value: height,
                      onChanged: (value) {
                        height = value;
                        setState(() {});
                      },
                      min: 20,
                      max: 200,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AgeWeightCostumeWidget(
                      heroTag1: "but1",
                      heroTag2: "but2",

                      title: "Weight",
                      value: weight,
                      addonPressed: () {
                        if (weight <= 250) {
                          weight++;
                          setState(() {});
                        }
                      },
                      removeonPressed: () {
                        if (weight > 2) {
                          weight--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: AgeWeightCostumeWidget(
                      heroTag1: "but3",
                      heroTag2: "but4",

                      title: "Age",
                      value: age,
                      addonPressed: () {
                        if (age < 100) {
                          age++;
                          setState(() {});
                        }
                      },
                      removeonPressed: () {
                        if (age > 0) {
                          age--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        color: Color(0xffE83D67),
        height: 100,
        onPressed: () {
          Navigator.of(context).pushNamed(
            "ResultScreen",
            arguments: CalculateBMI(
              age: age,
              height: height,
              isMale: isMale,
              weight: weight,
            ),
          );
        },
        child: Text(
          "Calculate",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}

class CalculateBMI {
  bool isMale;
  double height;
  int age;
  int weight;
  CalculateBMI({
    required this.age,
    required this.height,
    required this.isMale,
    required this.weight,
  });
}
