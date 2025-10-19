import 'package:flutter/material.dart';

class CustomBotton extends StatelessWidget {
   CustomBotton({this.onTap,super.key,required this.title});
String ?title;
VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            title!,
            style: TextStyle(color: Colors.cyanAccent, fontSize: 24),
          ),
        ),
      ),
    );
  }
}
