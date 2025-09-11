import 'package:flutter/material.dart';
class CustomIconSearchButton extends StatelessWidget {
  const CustomIconSearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(height: 10,width: 10,

      decoration: BoxDecoration(
          color: Colors.white.withOpacity(.05),
          borderRadius: BorderRadius.circular(16)
      ),
      child: Icon(Icons.search),
    );
  }
}
