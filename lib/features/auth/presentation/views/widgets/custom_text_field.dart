import 'package:flutter/material.dart';

class Costum_TextField extends StatelessWidget {
  final String? hintText;

 Costum_TextField({this.onChanged,super.key, this.hintText,required this.bscureText, required this.icon});
Function(String)?onChanged;
final bool ?bscureText ;
final Icon icon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if(value!.isEmpty)return "value is wrong";
      },
      onChanged: onChanged,
      obscureText: bscureText!,
      decoration: InputDecoration(
        
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white54),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
