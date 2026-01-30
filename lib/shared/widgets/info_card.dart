/// Bilgi ve istatistik blokları için ortak kart bileşeni.
import 'package:flutter/material.dart';

import '../../app/constants/app_colors.dart';

class InfoCard extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final Widget? child;
  final IconData? icon;
  final Color? accentColor;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  const InfoCard({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.icon,
    this.accentColor,
    this.onTap,
    this.padding = const EdgeInsets.all(18),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = (accentColor ?? AppColors.primary).withOpacity(0.12);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null || icon != null)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (accentColor ?? AppColors.primary).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: accentColor ?? AppColors.primary),
                ),
              if (icon != null) const SizedBox(width: 12),
              if (title != null)
                Expanded(
                  child: Text(
                    title!,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
            ],
          ),
        if (subtitle != null) ...[
          if (title != null || icon != null) const SizedBox(height: 8),
          Text(
            subtitle!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
            ),
          ),
        ],
        if (child != null) ...[
          if (title != null || subtitle != null || icon != null)
            const SizedBox(height: 12),
          child!,
        ],
      ],
    );

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: borderColor),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: padding,
          child: content,
        ),
      ),
    );
  }
}
