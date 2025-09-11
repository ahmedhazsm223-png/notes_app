import 'package:flutter/material.dart';


class CustomAppBarBody extends StatelessWidget {
  const CustomAppBarBody({
    super.key,
    required this.isDarkOrBright,
    required this.toggleTheme,
  });

  final bool isDarkOrBright;
  final VoidCallback toggleTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Row(
        children: [
          IconButton(
            icon: Icon(isDarkOrBright ? Icons.dark_mode : Icons.light_mode),
            onPressed: toggleTheme,
          ),
          const Spacer(),
          const Text(
            'Notes',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
