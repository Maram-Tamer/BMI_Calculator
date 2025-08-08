import 'package:bmi_calculator/utils/colors.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;

  String getCategory() {
    if (result < 18.5) {
      return 'UNDERWEIGHT';
    } else if (result < 25) {
      return 'NORMAL';
    } else if (result < 30) {
      return 'OVERWEIGHT';
    } else {
      return 'OBESE';
    }
  }

  Color getCategoryColor() {
    if (result < 18.5) {
      return AppColors.primaryColor;
    } else if (result < 25) {
      return Colors.green;
    } else if (result < 30) {
      return AppColors.primaryColor;
    } else {
      return AppColors.primaryColor;
    }
  }

  String getMessage() {
    if (result < 18.5) {
      return 'You have a lower than normal body weight. Try to eat more!';
    } else if (result < 25) {
      return 'your body weight is absolutely normal, Good job! 💪';
    } else if (result < 30) {
      return 'You have a higher than normal body weight. Try to exercise more!';
    } else {
      return 'You have a very high body weight. Please consult a doctor!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Your result',
          style: TextStyle(color: AppColors.whiteColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      getCategory(),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: getCategoryColor(),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      result.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        getMessage(),
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Recalculate',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
