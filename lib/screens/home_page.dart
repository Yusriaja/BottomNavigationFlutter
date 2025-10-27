import 'package:flutter/material.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PageController _pageController;
  int _currentPageIndex = 0;

  // Daftar halaman yang akan ditampilkan
  final List<Widget> _pages = [
    const _MainMenuPage(), // Halaman Home
    const _ProfilePage(), // Halaman Profil
    const _SettingsPage(), // Halaman Pengaturan
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPageIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Fungsi untuk pindah halaman saat item di-tap
  void _onItemTapped(int index) {
    _pageController.jumpToPage(index);
    setState(() {
      _currentPageIndex = index;
    });
  }

  // Fungsi untuk mengubah judul AppBar
  String _getPageTitle(int index) {
    switch (index) {
      case 0:
        return 'Menu Utama';
      case 1:
        return 'Profil';
      case 2:
        return 'Pengaturan';
      default:
        return 'Home';
    }
  }

  @override
  Widget build(BuildContext context) {
    const double panelBorderRadius = 24.0;
    // Tinggi bottom nav (termasuk gagang)
    const double bottomNavHeight = 75.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(_getPageTitle(_currentPageIndex)),
        backgroundColor: Colors.blueAccent,
        elevation: 2.0,
      ),
      body: SafeArea(
        child: SlidingUpPanel(
          // Tinggi panel saat tertutup (collapsed)
          minHeight: bottomNavHeight,
          // Tinggi panel saat terbuka (expanded)
          maxHeight: 400.0,

          // Style untuk panel
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(panelBorderRadius),
            topRight: Radius.circular(panelBorderRadius),
          ),
          boxShadow: const [
            BoxShadow(blurRadius: 8.0, color: Color.fromRGBO(0, 0, 0, 0.1)),
          ],

          // 1. BODY (Latar Belakang)
          // Ini adalah konten utama Anda (halaman-halaman)
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: _pages,
          ),

          // 2. PANEL (Saat Terbuka)
          // Ini adalah konten yang muncul saat ditarik ke atas
          panel: _buildExpandedPanel(),

          // 3. COLLAPSED (Saat Tertutup)
          // Ini adalah Bottom Navigation Bar kustom Anda dengan gagang
          collapsed: _buildCollapsedNavigation(),
        ),
      ),
    );
  }

  // Helper untuk membangun Bottom Navigation Bar kustom
  Widget _buildCollapsedNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: Column(
        children: [
          // GAGANG/INDIKATOR
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),

          // DAFTAR ICON NAVIGASI
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, '', 0),
                _buildNavItem(Icons.person, '', 1),
                _buildNavItem(Icons.info, '', 2),
                _buildNavItem(Icons.settings, '', 3),
                _buildNavItem(Icons.info, '', 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper untuk membangun konten panel yang diperluas
  Widget _buildExpandedPanel() {
    return Container(
      // Container ini diperlukan agar borderRadius berfungsi
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: const Column(
        children: [
          // Gagang tidak perlu lagi di sini, karena sudah ada di collapsed view
          Expanded(
            child: Center(
              child: Text(
                'Konten Tambahan (Expanded Body)',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper untuk membuat item navigasi
  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = _currentPageIndex == index;
    final Color color = isSelected ? Colors.blueAccent : Colors.grey;

    return InkWell(
      onTap: () => _onItemTapped(index),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        // Padding disesuaikan agar pas
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// --- Konten Halaman-Halaman ---
// (Ini adalah widget placeholder untuk 3 halaman Anda)

class _MainMenuPage extends StatelessWidget {
  const _MainMenuPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Center(
          child: Text(
            'Selamat Datang!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 24),
        _buildMenuItem(
          context,
          icon: Icons.article,
          title: 'Menu Satu',
          subtitle: 'Deskripsi singkat menu satu',
          onTap: () {},
        ),
        _buildMenuItem(
          context,
          icon: Icons.calculate,
          title: 'Menu Dua',
          subtitle: 'Deskripsi singkat menu dua',
          onTap: () {},
        ),
      ],
    );
  }

  // Widget helper untuk item menu
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.blueAccent),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Halaman Profil', style: TextStyle(fontSize: 24)),
    );
  }
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Halaman Pengaturan', style: TextStyle(fontSize: 24)),
    );
  }
}
