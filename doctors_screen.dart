import 'package:flutter/material.dart';

import '../services/firebase_auth_service.dart';
import 'login_screen.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({
    super.key,
    required this.authService,
  });

  final FirebaseAuthService authService;

  static const Color _primaryTeal = Color(0xFF00897B);
  static const Color _bgGrey = Color(0xFFF5F5F5);

  Future<void> _logout(BuildContext context) async {
    await authService.signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LoginScreen(authService: authService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgGrey,
      appBar: AppBar(
        backgroundColor: _primaryTeal,
        foregroundColor: Colors.white,
        title: const Text('Doctors'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign out',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Doctors list goes here',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}