import 'package:flutter/material.dart';

class Noofcolloctions extends StatelessWidget {
  final int num;
  final String title;
  const Noofcolloctions({super.key, required this.num, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$num",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).dialogBackgroundColor,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Urbanist',
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).focusColor,
          ),
        ),
      ],
    );
  }
}
