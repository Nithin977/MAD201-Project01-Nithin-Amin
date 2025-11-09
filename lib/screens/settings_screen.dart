/// Settings: toggle theme, set currency preference, and show USD→CAD rate via http.
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SettingsScreen extends StatefulWidget {
  final Future<void> Function(bool isDark) onThemeChange;
  const SettingsScreen({super.key, required this.onThemeChange});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDark = false;
  String _currency = 'CAD';
  String _rateText = '—';

  @override
  void initState() {
    super.initState();
    _loadPrefs();
    _fetchRate();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDark = prefs.getBool('isDark') ?? false;
      _currency = prefs.getString('currency') ?? 'CAD';
    });
  }

  Future<void> _saveCurrency(String c) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currency', c);
    setState(() => _currency = c);
  }

  Future<void> _toggleTheme(bool v) async {
    setState(() => _isDark = v);
    await widget.onThemeChange(v);
  }

  Future<void> _fetchRate() async {
    try {
      final uri = Uri.parse('https://api.exchangerate-api.com/v4/latest/USD');
      final resp = await http.get(uri);
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as Map<String, dynamic>;
        final rates = data['rates'] as Map<String, dynamic>;
        final cad = (rates['CAD'] as num).toDouble();
        setState(() => _rateText = '1 USD = ${cad.toStringAsFixed(4)} CAD');
      } else {
        setState(() => _rateText = 'Failed: ${resp.statusCode}');
      }
    } catch (e) {
      setState(() => _rateText = 'Error fetching rate');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Dark Theme'),
                Switch(value: _isDark, onChanged: _toggleTheme),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Currency'),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _currency,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'CAD', child: Text('CAD')),
                DropdownMenuItem(value: 'USD', child: Text('USD')),
                DropdownMenuItem(value: 'INR', child: Text('INR')),
              ],
              onChanged: (v) {
                if (v != null) _saveCurrency(v);
              },
            ),
            const SizedBox(height: 16),
            const Text('USD → CAD Conversion (via http)'),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Latest Rate:'),
                    Text(_rateText),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _fetchRate,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh Rate'),
            )
          ],
        ),
      ),
    );
  }
}
