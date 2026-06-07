import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'English';
  String _selectedCurrency = 'LKR';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Settings', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('ACCOUNT', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white54)),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.person_outline, color: Colors.white70),
            title: Text('Edit Profile', style: GoogleFonts.poppins(color: Colors.white)),
            trailing: const Icon(Icons.chevron_right, color: Colors.white54),
            onTap: () {},
          ),
          const SizedBox(height: 24),
          Text('PREFERENCES', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white54)),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.notifications_outlined, color: Colors.white70),
            title: Text('Push Notifications', style: GoogleFonts.poppins(color: Colors.white)),
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (value) => setState(() => _notificationsEnabled = value),
              activeColor: Colors.white,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language_outlined, color: Colors.white70),
            title: Text('Language', style: GoogleFonts.poppins(color: Colors.white)),
            trailing: DropdownButton<String>(
              value: _selectedLanguage,
              dropdownColor: Colors.grey[900],
              underline: const SizedBox(),
              items: ['English', 'French', 'Arabic'].map((item) {
                return DropdownMenuItem(value: item, child: Text(item, style: const TextStyle(color: Colors.white)));
              }).toList(),
              onChanged: (value) => setState(() => _selectedLanguage = value!),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Colors.white70),
            title: Text('Currency', style: GoogleFonts.poppins(color: Colors.white)),
            trailing: DropdownButton<String>(
              value: _selectedCurrency,
              dropdownColor: Colors.grey[900],
              underline: const SizedBox(),
              items: ['LKR', 'USD', 'EUR'].map((item) {
                return DropdownMenuItem(value: item, child: Text(item, style: const TextStyle(color: Colors.white)));
              }).toList(),
              onChanged: (value) => setState(() => _selectedCurrency = value!),
            ),
          ),
        ],
      ),
    );
  }
}