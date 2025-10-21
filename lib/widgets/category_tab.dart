import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryTab extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;

  const CategoryTab({
    super.key,
    required this.text,
    required this.isSelected,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (isSelected ? Colors.blue.shade50 : Colors.grey.shade100),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: textColor ?? (isSelected ? Colors.blue : Colors.grey),
          fontWeight: FontWeight.w500,
          fontSize: fontSize ?? 14,
        ),
      ),
    );
  }
}
