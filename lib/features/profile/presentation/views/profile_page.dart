import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_project/features/favorite/presentation/views/favorite.dart';
import 'package:the_project/features/home/presentation/views/home.dart';
import 'package:the_project/features/login/presentation/views/login.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text('Profile'),
        centerTitle: true,
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),
          _buildProfileHeader(),
          const SizedBox(height: 30),
          _buildMenuItem(Icons.person_outline, "Edit Profile"),
          _buildMenuItem(
            Icons.favorite_border,
            "Favorite",
            isDestructive: false,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => FavoritePage()),
              );
            },
          ),
          _buildMenuItem(Icons.notifications_none, "Notifications"),
          _buildMenuItem(Icons.settings_outlined, "Settings"),
          _buildMenuItem(Icons.help_outline, "Help and Support"),
          _buildMenuItem(Icons.verified_user_outlined, "Terms and Conditions"),
          _buildMenuItem(
            Icons.logout,
            "Log Out",
            isDestructive: true,
            onTap: () {
              _showLogoutDialog(context, ref);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('ASSETS/IMAGES/Vecto11r.png'),
            ),
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1A2E35),
              child: Icon(Icons.edit, color: Colors.white, size: 18),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          "Daniel Martinez",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Text("+123 856479683", style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title, {
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : Colors.black87),
      title: Text(
        title,
        style: TextStyle(color: isDestructive ? Colors.red : Colors.black87),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Logout",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text("Are you sure you want to log out?"),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A2E35),
                      foregroundColor: Colors.white,
                    ),
                    onPressed:
                        //  () =>
                        //     ref.read(profileControllerProvider.notifier).logout(),
                        () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                    child: const Text("Yes, Logout"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
