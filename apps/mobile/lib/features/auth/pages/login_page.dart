import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../widgets/google_button.dart';

class LoginPage extends StatelessWidget {
  final AuthController controller;

  const LoginPage({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFF6F5F2),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const Spacer(flex: 2),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 30,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/icons/kotoba_logo_small.png',
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.language,
                      size: 80,
                      color: Colors.black12,
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                const Text(
                  "Kotoba",
                  style: TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.5,
                    color: Color(0xFF2D2D2D),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Master Japanese,\none card at a time.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFF8E8E8E),
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
                const Spacer(flex: 3),
                ListenableBuilder(
                  listenable: controller,
                  builder: (context, child) {
                    if (controller.isLoading) {
                      return const CircularProgressIndicator(color: Color(0xFF2D2D2D));
                    }
                    return GoogleButton(
                      onPressed: () async {
                        await controller.login();
                        if (controller.error != null && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(controller.error!)),
                          );
                        }
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  "By continuing, you agree to our Terms",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black.withValues(alpha: 0.3),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
