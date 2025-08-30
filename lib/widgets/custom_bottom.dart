import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.title, this.onTap, this.color});
  final String title;
  Color? color;
  AsyncCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color,
        ),

        child: Center(
          child: Text(
            title,
            style: TextStyle(fontSize: 22, color: Color(0xff26435f)),
          ),
        ),
      ),
    );
  }
}
