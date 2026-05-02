import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exercise3SharedPreferences extends StatefulWidget {
  const Exercise3SharedPreferences({super.key});

  @override
  State<Exercise3SharedPreferences> createState() => _Exercise3SharedPreferencesState();
}

class _Exercise3SharedPreferencesState extends State<Exercise3SharedPreferences> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _savedName = '';
  String _savedAge = '';
  String _savedEmail = '';
  String _savedTimestamp = '';
  bool _hasData = false;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _nameController.text);
    await prefs.setString('age', _ageController.text);
    await prefs.setString('email', _emailController.text);
    final timestamp = DateTime.now().toString();
    await prefs.setString('timestamp', timestamp);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data Saved Successfully!')),
      );
    }
  }

  Future<void> _showData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedName = prefs.getString('name') ?? '';
      _savedAge = prefs.getString('age') ?? '';
      _savedEmail = prefs.getString('email') ?? '';
      _savedTimestamp = prefs.getString('timestamp') ?? '';
      _hasData = _savedName.isNotEmpty || _savedAge.isNotEmpty || _savedEmail.isNotEmpty;
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() {
      _savedName = '';
      _savedAge = '';
      _savedEmail = '';
      _savedTimestamp = '';
      _hasData = false;
      _nameController.clear();
      _ageController.clear();
      _emailController.clear();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data Cleared!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3: Shared Preferences'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _ageController,
              decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _saveData,
                  child: const Text('Save Data'),
                ),
                ElevatedButton(
                  onPressed: _showData,
                  child: const Text('Show Data'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _clearData,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red[100]),
              child: const Text('Clear Data', style: TextStyle(color: Colors.red)),
            ),
            const Divider(height: 48, thickness: 2),
            const Text(
              'Saved Information:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (!_hasData)
              const Text('No data is currently available.', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey))
            else
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Name: ${_savedName.isEmpty ? "N/A" : _savedName}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Age: ${_savedAge.isEmpty ? "N/A" : _savedAge}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Email: ${_savedEmail.isEmpty ? "N/A" : _savedEmail}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Last Saved: ${_savedTimestamp.isEmpty ? "N/A" : _savedTimestamp}', 
                        style: const TextStyle(fontSize: 14, color: Colors.blueGrey),
                      ),
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
