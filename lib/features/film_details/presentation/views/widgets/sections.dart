import 'package:flutter/material.dart';

class Sections extends StatelessWidget {
  const Sections({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Section(
      title: 'Film Info',
      onTap: () {
        // اعرض معلومات الفيلم
      },
    ),
    Section(
      title: 'Cast',
      onTap: () {
        // اعرض الممثلين
      },
    ),
    Section(
      title: 'Crew',
      onTap: () {
        // اعرض طاقم العمل
      },
    ),
  ],
);

  }
}


class Section extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isSelected;

  const Section({
    super.key,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Material(
      color: Colors.transparent, // 💧 علشان نلغي أي خلفية افتراضية
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,     // 🧼 يشيل تأثير الضغط
        highlightColor: Colors.transparent,  // 🧼 يشيل الخط الأصفر
        child: Container(
          width: screenWidth / 3,
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          child: Text(
            title.toUpperCase(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
