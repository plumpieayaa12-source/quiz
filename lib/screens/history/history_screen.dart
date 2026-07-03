import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/providers/history_provider.dart';
import 'package:medic_reminder/widgets/custom_card.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final historyProvider = context.watch<HistoryProvider>();
    final history = historyProvider.history;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Minum Obat')),
      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/images/medicine_placeholder.svg',
                    width: 160,
                    height: 160,
                  ),
                  const SizedBox(height: 16),
                  const Text('Belum ada riwayat minum obat.'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CustomCard(
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/pill_icon.svg',
                          width: 42,
                          height: 42,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Obat ID: ${item.medicineId}'),
                              Text('Tanggal: ${item.date}'),
                              Text('Waktu: ${item.time}'),
                              Text('Status: ${item.status.name}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
