import 'package:calculator/screens/ultis/AppColors.dart';
import 'package:calculator/screens/ultis/Style.dart';
import 'package:calculator/widgets/Custom_Button.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  static const routname = "calculator";
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String result = "";
  String rhs = "";
  String lhs = "";
  late String savedOperator = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ///text
            Expanded(
              flex: 6,

              child: Center(
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    result,
                    textAlign: TextAlign.end,
                    style: Style.white48medium,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: CustomButton(
                      x: onAcClicked,
                      text: "Ac",
                      backgroundColor: AppColors.lightGray,
                      textColor: AppColors.white,
                      size: 25,
                    ),
                  ),

                  Expanded(
                    child: CustomButton(
                      x: onCclicked,
                      text: "C",
                      backgroundColor: AppColors.lightGray,
                      textColor: AppColors.white,
                    ),
                  ),
                  Expanded(
                    child: CustomButton(
                      x: onOperatorClick,
                      text: "/",
                      backgroundColor: AppColors.lightBlue,
                      textColor: AppColors.white,
                    ),
                  ),
                  Expanded(
                    child: CustomButton(
                      x: onOperatorClick,
                      text: "*",
                      backgroundColor: AppColors.lightBlue,
                      textColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: CustomButton(text: "7", x: onDigitClick),
                  ),

                  Expanded(
                    child: CustomButton(text: "8", x: onDigitClick),
                  ),
                  Expanded(
                    child: CustomButton(text: "9", x: onDigitClick),
                  ),
                  Expanded(
                    child: CustomButton(
                      x: onOperatorClick,
                      text: "-",
                      backgroundColor: AppColors.lightBlue,
                      textColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        ///4 , 5 , 6
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CustomButton(text: "4", x: onDigitClick),
                              CustomButton(text: "5", x: onDigitClick),
                              CustomButton(text: "6", x: onDigitClick),
                            ],
                          ),
                        ),

                        ///123
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CustomButton(text: "1", x: onDigitClick),
                              CustomButton(text: "2", x: onDigitClick),
                              CustomButton(text: "3", x: onDigitClick),
                            ],
                          ),
                        ),

                        /// 0 , .
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              CustomButton(text: "0", flex: 2, x: onDigitClick),
                              CustomButton(text: ".", x: onDigitClick),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// = , +
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: CustomButton(
                            x: onOperatorClick,
                            text: "+",
                            backgroundColor: AppColors.lightBlue,
                            textColor: AppColors.white,
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            x: onEqualClick,
                            text: "=",
                            backgroundColor: AppColors.lightGray,
                            textColor: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  onDigitClick(String digit) {
    if (savedOperator.contains("=") && digit.isNotEmpty) {

      savedOperator = "";
      result = "";
      lhs = "";
    }

    if (result.contains('.') && digit == '.') return;
    result += digit;

    setState(() {});
  }

  onOperatorClick(String clickedOperator) {

    if (savedOperator.contains("=")) {
     lhs = result;
      savedOperator = clickedOperator;
      result = "";
      setState(() {});
    }

    if (savedOperator.isEmpty) {
      lhs = result;
      savedOperator = clickedOperator;
      result='';
      setState(() {});
    } else {
      if (result.isEmpty) return;
      lhs = Calculate(lhs, savedOperator, result);
      savedOperator = clickedOperator;
      result ="";
      setState(() {});
    }

  }

  String Calculate(String lhs, String operator, String rhs) {
    double n1 = double.parse(lhs);
    double n2 = double.parse(rhs);
    if (operator == "+") {
      return "${n1 + n2}";
    } else if (operator == "-") {
      return "${n1 - n2}";
    } else if (operator == "*") {
      return "${n1 * n2}";
    } else {
      return "${n1 / n2}";
    }
  }

  void onEqualClick(_) {
    if (result.isEmpty) return;
    result = Calculate(lhs, savedOperator, result);
    lhs = "";
    savedOperator = "=";
    setState(() {});
  }

  void onAcClicked(_) {
    result = "";
    lhs = "";
    savedOperator = "";
    setState(() {});
  }

  onCclicked(_) {

if (result.isNotEmpty) {
  result = result.substring(0, result.length - 1);
  setState(() {});
}

  }
}
