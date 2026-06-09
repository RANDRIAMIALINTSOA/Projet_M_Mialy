import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VaultPinScreen extends StatefulWidget {
  final VoidCallback onSuccess;

  const VaultPinScreen({super.key, required this.onSuccess});

  @override
  State<VaultPinScreen> createState() => _VaultPinScreenState();
}

class _VaultPinScreenState extends State<VaultPinScreen>
    with SingleTickerProviderStateMixin {
  static const String _correctPin = "098765";
  static const int _pinLength = 6;

  String _enteredPin = "";
  bool _isError = false;
  int _failAttempts = 0;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 10).chain(
      CurveTween(curve: Curves.elasticIn),
    ).animate(_shakeController);
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKey(String digit) {
    if (_enteredPin.length >= _pinLength) return;
    setState(() {
      _isError = false;
      _enteredPin += digit;
    });
    if (_enteredPin.length == _pinLength) {
      _checkPin();
    }
  }

  void _onDelete() {
    if (_enteredPin.isEmpty) return;
    setState(() {
      _isError = false;
      _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
    });
  }

  Future<void> _checkPin() async {
    await Future.delayed(const Duration(milliseconds: 150));
    if (_enteredPin == _correctPin) {
      widget.onSuccess();
    } else {
      _failAttempts++;
      _shakeController.forward(from: 0);
      setState(() {
        _isError = true;
        _enteredPin = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2340),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // Lock icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: const Icon(Icons.shield_rounded, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 24),

            Text(
              "Coffre de Preuves",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Entrez votre code d'accès à 6 chiffres",
              style: GoogleFonts.poppins(
                color: Colors.white.withOpacity(0.55),
                fontSize: 13,
              ),
            ),

            const Spacer(),

            // PIN dots with shake animation
            AnimatedBuilder(
              animation: _shakeAnimation,
              builder: (context, child) => Transform.translate(
                offset: Offset(
                  _isError ? (_shakeAnimation.value % 2 == 0 ? _shakeAnimation.value : -_shakeAnimation.value) : 0,
                  0,
                ),
                child: child,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pinLength, (i) {
                  final filled = i < _enteredPin.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: filled ? 16 : 14,
                    height: filled ? 16 : 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isError
                          ? Colors.red
                          : filled
                              ? Colors.white
                              : Colors.white.withOpacity(0.2),
                      border: Border.all(
                        color: _isError
                            ? Colors.red
                            : filled
                                ? Colors.white
                                : Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                  );
                }),
              ),
            ),

            if (_isError) ...[
              const SizedBox(height: 12),
              Text(
                _failAttempts >= 3
                    ? "⚠️ Trop de tentatives échouées ($_failAttempts)"
                    : "Code incorrect. Réessayez.",
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.red[300],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ] else
              const SizedBox(height: 30),

            const Spacer(),

            // PIN Keypad
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
              child: Column(
                children: [
                  Row(children: [
                    _PinKey(digit: "1", onTap: _onKey),
                    _PinKey(digit: "2", onTap: _onKey),
                    _PinKey(digit: "3", onTap: _onKey),
                  ]),
                  const SizedBox(height: 16),
                  Row(children: [
                    _PinKey(digit: "4", onTap: _onKey),
                    _PinKey(digit: "5", onTap: _onKey),
                    _PinKey(digit: "6", onTap: _onKey),
                  ]),
                  const SizedBox(height: 16),
                  Row(children: [
                    _PinKey(digit: "7", onTap: _onKey),
                    _PinKey(digit: "8", onTap: _onKey),
                    _PinKey(digit: "9", onTap: _onKey),
                  ]),
                  const SizedBox(height: 16),
                  Row(children: [
                    // Empty space
                    const Expanded(child: SizedBox()),
                    _PinKey(digit: "0", onTap: _onKey),
                    // Delete
                    Expanded(
                      child: GestureDetector(
                        onTap: _onDelete,
                        child: Container(
                          height: 64,
                          margin: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: Colors.white.withOpacity(0.05),
                          ),
                          child: const Center(
                            child: Icon(Icons.backspace_outlined, color: Colors.white, size: 24),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ],
              ),
            ),

            // Cancel button
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Annuler",
                style: GoogleFonts.poppins(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PIN KEY BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class _PinKey extends StatelessWidget {
  final String digit;
  final void Function(String) onTap;

  const _PinKey({required this.digit, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(digit),
        child: Container(
          height: 64,
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withOpacity(0.08),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Center(
            child: Text(
              digit,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
