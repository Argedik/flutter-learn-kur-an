/// Harfleri grid içinde gösteren tekrar kullanılabilir kutucuk.
import 'package:flutter/material.dart';

import '../../app/constants/app_colors.dart';
import '../../data/models/letter.dart';

class LetterTile extends StatelessWidget {
  final Letter letter;
  final VoidCallback? onTap;

  const LetterTile({
    super.key,
    required this.letter,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                letter.arabicChar,
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 42,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                letter.titleTr,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
