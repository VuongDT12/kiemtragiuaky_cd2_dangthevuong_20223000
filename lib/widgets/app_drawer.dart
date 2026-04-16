import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final Function(int)? onTabSelected; // Thêm callback để chuyển tab

  const AppDrawer({super.key, this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade800, Colors.blue.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.blue),
              ),
            ),
            accountName: const Text(
              'Đặng Thế Vương',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: const Text(
              'MSSV: 20223000\nLớp: DCCNTT13.10.16',
              style: TextStyle(height: 1.4),
            ),
          ),
          
          _createDrawerItem(
            icon: Icons.home_rounded,
            text: 'Trang chủ',
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(0); // Chuyển về tab 0
            },
          ),
          _createDrawerItem(
            icon: Icons.favorite_rounded,
            text: 'Tin tức yêu thích',
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(1); // Chuyển về tab 1
            },
          ),
          _createDrawerItem(
            icon: Icons.info_outline_rounded,
            text: 'Về ứng dụng (About)',
            onTap: () {
              Navigator.pop(context);
              _showAboutDialog(context);
            },
          ),
          
          const Divider(),
          
          _createDrawerItem(
            icon: Icons.settings_rounded,
            text: 'Cài đặt',
            onTap: () => Navigator.pop(context),
          ),
          
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text(
              'Phiên bản 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _createDrawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade700),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'News App',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.newspaper, color: Colors.blue, size: 40),
      children: [
        const Text('Ứng dụng cập nhật tin tức dành cho sinh viên.'),
        const SizedBox(height: 10),
        const Text('Phát triển bởi: Đặng Thế Vương'),
      ],
    );
  }
}
