import 'package:flutter/material.dart';

class Exercise4Async extends StatefulWidget {
  const Exercise4Async({super.key});

  @override
  State<Exercise4Async> createState() => _Exercise4AsyncState();
}

class _Exercise4AsyncState extends State<Exercise4Async> {
  bool _isLoading = true;
  String _message = 'Loading user...';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    // Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    
    // Update the UI
    if (mounted) {
      setState(() {
        _isLoading = false;
        _message = 'User loaded successfully!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 4: Async Programming'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
            ],
            Text(
              _message,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: _isLoading ? Colors.grey : Colors.green,
              ),
            ),
            if (!_isLoading) ...[
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _message = 'Loading user...';
                  });
                  _loadUser();
                },
                child: const Text('Reload User'),
              )
            ]
          ],
        ),
      ),
    );
  }
}
