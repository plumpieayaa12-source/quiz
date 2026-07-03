import 'package:flutter/material.dart';
import 'package:medic_reminder/core/models/history_model.dart';
import 'package:medic_reminder/core/constants/theme.dart';

class HistoryBadge extends StatelessWidget {
  final HistoryStatus status;

  const HistoryBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    String text;
    switch (status) {
      case HistoryStatus.diminum:
        bg = AppColors.success;
        text = 'Diminum';
        break;
      case HistoryStatus.terlewat:
        bg = AppColors.error;
        text = 'Terlewat';
        break;
      case HistoryStatus.akanDatang:
        bg = AppColors.warning;
        text = 'Akan datang';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text,
          style: TextStyle(color: bg, fontWeight: FontWeight.w600)),
    );
  }
}
