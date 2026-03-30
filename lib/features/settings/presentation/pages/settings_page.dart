import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:motivatinal_app/core/providers/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración'), elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Theme settings
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Column(
                  children: [
                    Consumer<ThemeProvider>(
                      builder: (context, themeProvider, child) {
                        final isDarkMode =
                            themeProvider.themeMode == ThemeMode.dark;
                        return ListTile(
                          leading: Icon(
                            isDarkMode ? Icons.dark_mode : Icons.light_mode,
                          ),
                          title: const Text('Modo oscuro'),
                          trailing: Switch(
                            value: isDarkMode,
                            onChanged: (value) {
                              themeProvider.toggleTheme();
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Notifications settings
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(CupertinoIcons.bell),
                      title: const Text('Notificaciones'),
                      subtitle: const Text('Mantener habilitadas'),
                      trailing: const Icon(CupertinoIcons.forward),
                      onTap: () {
                        // Navigate to notifications settings
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // About section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(CupertinoIcons.info_circle),
                      title: const Text('Acerca de'),
                      subtitle: const Text('Versión 1.0.0'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(CupertinoIcons.doc_text),
                      title: const Text('Términos y privacidad'),
                      trailing: const Icon(CupertinoIcons.forward),
                      onTap: () {
                        // Show terms
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Danger zone
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Colors.red.withOpacity(0.1),
                child: ListTile(
                  leading: const Icon(CupertinoIcons.trash, color: Colors.red),
                  title: const Text(
                    'Limpiar datos',
                    style: TextStyle(color: Colors.red),
                  ),
                  subtitle: const Text('Eliminar todos los objetivos y datos'),
                  onTap: () {
                    _showClearDataDialog(context);
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar datos'),
        content: const Text(
          '¿Estás seguro? Esta acción eliminará todos tus objetivos y no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              // Clear data
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Datos eliminados')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
