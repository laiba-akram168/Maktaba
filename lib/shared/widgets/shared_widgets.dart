import 'package:flutter/material.dart';

class CategoryTag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const CategoryTag(
      {super.key, required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(50)),
      child: Text(label,
          style:
              TextStyle(fontSize: 10, color: fg, fontWeight: FontWeight.w500)),
    );
  }
}
