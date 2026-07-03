import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/core/constants/theme.dart';
import 'package:medic_reminder/providers/auth_provider.dart';
import 'package:medic_reminder/providers/medicine_provider.dart';
import 'package:medic_reminder/routes/app_routes.dart';
import 'package:medic_reminder/widgets/bottom_nav_bar.dart';
import 'package:medic_reminder/widgets/custom_card.dart';
import 'package:medic_reminder/widgets/medicine_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // 0: Home, 1: Medicine, 2: History, 3: Profile

  @override
  Widget build(BuildContext context) {
    final medicineProvider = Provider.of<MedicineProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.currentUser?.fullname ?? 'User';

    final todayMeds = medicineProvider.medicines.where((med) {
      // Simple filter: show medicines that are active and have a time today
      // For demo we just show all active medicines
      return med.isActive;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_outlined),
            onPressed: () async {
              await authProvider.logout();
              if (!mounted) return;
              Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
            },
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => await medicineProvider.loadMedicines(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CustomCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Halo, $userName', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 6),
                  Text(
                    'Jangan lupa minum obat hari ini agar terapi tetap berjalan lancar.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (todayMeds.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Obat selanjutnya', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  MedicineCard(medicine: todayMeds.first),
                  const SizedBox(height: 20),
                ],
              ),
            Text('Daftar obat hari ini', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            if (todayMeds.isEmpty)
              CustomCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.medication_outlined, size: 44, color: AppColors.primary),
                    const SizedBox(height: 8),
                    const Text('Belum ada obat aktif hari ini.'),
                  ],
                ),
              )
            else
              ...todayMeds.map((med) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: MedicineCard(
                      medicine: med,
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.detailMedicine,
                        arguments: {'id': med.id},
                      ),
                    ),
                  )),
            const SizedBox(height: 20),
            CustomCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  Icon(Icons.water_drop_outlined, size: 36, color: AppColors.primary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tips: Minum cukup air putih setiap hari untuk membantu penyerapan obat.',
                      style: TextStyle(fontSize: 13),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addMedicine),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          switch (index) {
            case 0:
              // already here
              break;
            case 1:
              Navigator.of(context).pushNamed(AppRoutes.usedMedicines);
              break;
            case 2:
              Navigator.of(context).pushNamed(AppRoutes.history);
              break;
            case 3:
              Navigator.of(context).pushNamed(AppRoutes.profile);
              break;
          }
        },
      ),
    );
  }
}
