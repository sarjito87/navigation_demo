import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Bagian Profil Singkat
          Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.person, color: Colors.white, size: 35),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Pembaca Setia",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text("pembaca@email.com"),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_note),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Grup Pengaturan Aplikasi
          Text(
            "Preferensi",
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text("Mode Gelap"),
            subtitle: const Text("Ubah tampilan menjadi gelap"),
            value: _isDarkMode,
            onChanged: (value) {
              setState(() => _isDarkMode = value);
            },
          ),

          SwitchListTile(
            secondary: const Icon(Icons.notifications_none_outlined),
            title: const Text("Notifikasi"),
            subtitle: const Text("Dapatkan info buku terbaru"),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() => _notificationsEnabled = value);
            },
          ),

          const Divider(height: 32),

          // Grup Lainnya
          Text(
            "Lainnya",
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("Tentang Aplikasi"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "Flutter Book Demo",
                applicationVersion: "1.0.0",
                applicationIcon: const FlutterLogo(),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Keluar", style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              // Contoh aksi logout sederhana
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Berhasil keluar")),
              );
            },
          ),
        ],
      ),
    );
  }
}