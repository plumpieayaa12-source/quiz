import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medic_reminder/core/constants/theme.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';
import 'package:medic_reminder/widgets/custom_card.dart';

class MedicineCard extends StatelessWidget {
  final MedicineModel medicine;
  final VoidCallback? onTap;

  const MedicineCard({super.key, required this.medicine, this.onTap});

  @override
  Widget build(BuildContext context) {
    // Decode first time for preview
    final times = (medicine.times.isNotEmpty)
        ? (medicine.times
            .substring(1, medicine.times.length - 1)
            .split(', ')
            .first)
        : '-';
    final nextDose = times; // simplistic

    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        child: Row(
          children: [
            if (medicine.photo != null && medicine.photo!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(medicine.photo!),
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                ),
              )
            else
              SvgPicture.asset(
                'assets/images/medicine_placeholder.svg',
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medicine.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Dosis: ${medicine.dose}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Jam: $nextDose',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
