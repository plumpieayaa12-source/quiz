import 'package:flutter/material.dart';
import 'package:medic_reminder/routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_OnboardPage> _pages = [
    _OnboardPage(
      image: Icons.medication,
      title: 'Pengingat Minum Obat',
      description: 'Jangan lupa minum obat setiap hari.',
    ),
    _OnboardPage(
      image: Icons.notifications,
      title: 'Notifikasi Otomatis',
      description: 'Pengingat otomatis muncul tepat waktu.',
    ),
    _OnboardPage(
      image: Icons.history,
      title: 'Riwayat Konsumsi',
      description: 'Pantau konsumsi obat harianmu.',
    ),
  ];

  void _next() {
    if (_currentIndex < _pages.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
    } else {
      _finish();
    }
  }

  void _skip() => _finish();

  void _finish() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FD),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentIndex = i),
                itemBuilder: (_, index) => _buildPage(_pages[index]),
              ),
            ),
            _buildIndicator(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  TextButton(
                    onPressed: _skip,
                    child: const Text('Skip'),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B61FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(_currentIndex == _pages.length - 1 ? 'Mulai' : 'Next'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardPage page) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(page.image, size: 120, color: const Color(0xFF7B61FF)),
        const SizedBox(height: 30),
        Text(page.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                )),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            page.description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }

  Widget _buildIndicator() {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_pages.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: _currentIndex == index ? 16 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: _currentIndex == index
                  ? const Color(0xFF7B61FF)
                  : Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }));
  }
}

class _OnboardPage {
  final IconData image;
  final String title;
  final String description;

  _OnboardPage({
    required this.image,
    required this.title,
    required this.description,
  });
}
