import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/core/models/history_model.dart';
import 'package:medic_reminder/core/models/medicine_model.dart';
import 'package:medic_reminder/providers/history_provider.dart';
import 'package:medic_reminder/providers/medicine_provider.dart';
import 'package:medic_reminder/routes/app_routes.dart';
import 'package:medic_reminder/widgets/custom_button.dart';

class MedicineDetailScreen extends StatelessWidget {
  final int medicineId;

  const MedicineDetailScreen({super.key, required this.medicineId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    MedicineModel? medicine;
    try {
      medicine = provider.medicines.firstWhere((m) => m.id == medicineId);
    } catch (_) {
      medicine = null;
    }

    if (medicine == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Obat')),
        body: const Center(child: Text('Obat tidak ditemukan')),
      );
    }

    final times = medicine.times.isNotEmpty
        ? (jsonDecode(medicine.times) as List<dynamic>)
            .map((t) => t.toString())
            .toList()
        : <String>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Obat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.of(context).pushNamed(
              AppRoutes.editMedicine,
              arguments: {'id': medicine!.id},
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _confirmDelete(context, provider, medicine!.id!),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (medicine!.photo != null && medicine!.photo!.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.file(
                File(medicine!.photo!),
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            SvgPicture.asset(
              'assets/images/medicine_placeholder.svg',
              height: 180,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          const SizedBox(height: 24),
          Text(medicine!.name, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Dosis: ${medicine!.dose}', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Frekuensi: ${medicine!.frequency}x sehari', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Waktu: ${times.join(', ')}', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Durasi: ${medicine!.duration} hari', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Mulai: ${medicine!.startDate}', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text('Berakhir: ${medicine!.endDate}', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          if (medicine!.note != null && medicine!.note!.isNotEmpty)
            Text('Catatan: ${medicine!.note}', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Reminder Aktif'),
            value: medicine!.isActive,
            onChanged: (_) {
              final toggled = medicine!.copyWith(isActive: !medicine!.isActive);
              final parsedTimes = (jsonDecode(medicine!.times) as List<dynamic>)
                  .map<TimeOfDay>((t) {
                final parts = (t as String).split(':');
                return TimeOfDay(
                  hour: int.parse(parts[0]),
                  minute: int.parse(parts[1]),
                );
              }).toList();
              provider.editMedicine(toggled, parsedTimes);
            },
          ),
          const SizedBox(height: 12),
          CustomButton(
            text: 'Selesai',
            onPressed: () async {
              final historyProvider = Provider.of<HistoryProvider>(context, listen: false);
              final now = DateTime.now();
              await provider.markAsCompleted(medicine!);
              await historyProvider.addEntry(
                HistoryModel(
                  medicineId: medicine!.id!,
                  date: DateFormat('yyyy-MM-dd').format(now),
                  time: DateFormat('HH:mm').format(now),
                  status: HistoryStatus.diminum,
                  createdAt: now.toIso8601String(),
                ),
              );
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, MedicineProvider provider, int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Apakah Anda yakin ingin menghapus obat ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await provider.deleteMedicine(id);
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
