import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';
import 'package:medic_reminder/providers/history_provider.dart';
import 'package:medic_reminder/providers/medicine_provider.dart';
import 'package:medic_reminder/widgets/custom_card.dart';

class UsedMedicinesScreen extends StatefulWidget {
  const UsedMedicinesScreen({super.key});

  @override
  State<UsedMedicinesScreen> createState() => _UsedMedicinesScreenState();
}

class _UsedMedicinesScreenState extends State<UsedMedicinesScreen> {
  @override
  Widget build(BuildContext context) {
    final historyProvider = context.watch<HistoryProvider>();
    final medicineProvider = context.watch<MedicineProvider>();

    final usedMedicines = historyProvider.history;

    return Scaffold(
      appBar: AppBar(title: const Text('Obat yang Pernah Dipakai')),
      body: usedMedicines.isEmpty
          ? const Center(child: Text('Belum ada obat yang pernah diminum.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: usedMedicines.length,
              itemBuilder: (context, index) {
                final item = usedMedicines[index];
                MedicineModel? medicine;
                try {
                  medicine = medicineProvider.medicines.firstWhere(
                    (med) => med.id == item.medicineId,
                  );
                } catch (_) {
                  medicine = null;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          medicine?.name ?? 'Obat tidak ditemukan',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text('Diminum pada: ${item.date} ${item.time}'),
                        Text('Status: ${item.status.name}'),
                        if (medicine != null) ...[
                          const SizedBox(height: 8),
                          Text('Dosis: ${medicine.dose}'),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
