import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../utils/auth_provider.dart';
import 'dashboard_screen.dart';

class PINCreationScreen extends StatefulWidget {
  const PINCreationScreen({super.key});

  @override
  State<PINCreationScreen> createState() => _PINCreationScreenState();
}

class _PINCreationScreenState extends State<PINCreationScreen> {
  String _pin = '';
  String _confirmPin = '';
  bool _isConfirming = false;
  final int _pinLength = 4;

  void _onNumberPressed(String number) {
    HapticFeedback.lightImpact();
    
    setState(() {
      if (_isConfirming) {
        if (_confirmPin.length < _pinLength) {
          _confirmPin += number;
          if (_confirmPin.length == _pinLength) {
            _validatePIN();
          }
        }
      } else {
        if (_pin.length < _pinLength) {
          _pin += number;
          if (_pin.length == _pinLength) {
            _isConfirming = true;
          }
        }
      }
    });
  }

  void _onDeletePressed() {
    HapticFeedback.mediumImpact();
    
    setState(() {
      if (_isConfirming) {
        if (_confirmPin.isNotEmpty) {
          _confirmPin = _confirmPin.substring(0, _confirmPin.length - 1);
        }
      } else {
        if (_pin.isNotEmpty) {
          _pin = _pin.substring(0, _pin.length - 1);
        }
      }
    });
  }

  void _validatePIN() {
    if (_pin == _confirmPin) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      authProvider.setPIN(_pin);
      
      HapticFeedback.heavyImpact();
      
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else {
      HapticFeedback.vibrate();
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PINs do not match. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
      
      setState(() {
        _pin = '';
        _confirmPin = '';
        _isConfirming = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E3A8A),
              Color(0xFF3B82F6),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Spacer(),
                
                // Title
                Text(
                  _isConfirming ? 'Confirm Your PIN' : 'Create Your PIN',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                
                Text(
                  _isConfirming
                      ? 'Enter your PIN again to confirm'
                      : 'Enter a 4-digit PIN for quick access',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 40),
                
                // PIN Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pinLength, (index) {
                    bool isFilled = _isConfirming
                        ? index < _confirmPin.length
                        : index < _pin.length;
                    
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isFilled ? Colors.white : Colors.transparent,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    );
                  }),
                ),
                
                const Spacer(),
                
                // Number Pad
                _buildNumberPad(),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumberPad() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 350),
      child: Column(
        children: [
          _buildNumberRow(['1', '2', '3']),
          const SizedBox(height: 16),
          _buildNumberRow(['4', '5', '6']),
          const SizedBox(height: 16),
          _buildNumberRow(['7', '8', '9']),
          const SizedBox(height: 16),
          _buildNumberRow(['', '0', 'delete']),
        ],
      ),
    );
  }

  Widget _buildNumberRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) {
        if (number.isEmpty) {
          return const SizedBox(width: 80, height: 80);
        }
        
        if (number == 'delete') {
          return _buildNumberButton(
            child: const Icon(Icons.backspace_outlined, color: Colors.white),
            onPressed: _onDeletePressed,
          );
        }
        
        return _buildNumberButton(
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          onPressed: () => _onNumberPressed(number),
        );
      }).toList(),
    );
  }

  Widget _buildNumberButton({
    required Widget child,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
