import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:food_delivery_app/domain/providers/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text("Settings", style: GoogleFonts.montserrat()),
        backgroundColor: colorScheme.tertiary,
        foregroundColor: colorScheme.inversePrimary,
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Dark mode toggle
            Container(
              decoration: BoxDecoration(
                color: colorScheme.tertiary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(
                  themeProvider.isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: colorScheme.inversePrimary,
                ),
                title: Text(
                  "Dark Mode",
                  style: GoogleFonts.montserrat(
                    color: colorScheme.inversePrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  themeProvider.isDarkMode ? "Currently dark" : "Currently light",
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    color: colorScheme.inversePrimary.withOpacity(0.5),
                  ),
                ),
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (_) => themeProvider.toggleTheme(),
                  activeColor: colorScheme.inversePrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // App info
            Container(
              decoration: BoxDecoration(
                color: colorScheme.tertiary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.info_outline,
                        color: colorScheme.inversePrimary),
                    title: Text(
                      "App Version",
                      style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary,
                          fontWeight: FontWeight.w500),
                    ),
                    trailing: Text(
                      "1.0.0",
                      style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary.withOpacity(0.5)),
                    ),
                  ),
                  Divider(
                      height: 1,
                      color: colorScheme.inversePrimary.withOpacity(0.08)),
                  ListTile(
                    leading: Icon(Icons.storage_outlined,
                        color: colorScheme.inversePrimary),
                    title: Text(
                      "Storage",
                      style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary,
                          fontWeight: FontWeight.w500),
                    ),
                    trailing: Text(
                      "SQLite (local)",
                      style: GoogleFonts.montserrat(
                          color: colorScheme.inversePrimary.withOpacity(0.5)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
