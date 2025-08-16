import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

//Home Footer Links Section
class FooterLinks extends StatelessWidget {
  const FooterLinks({super.key, this.onDisclaimerTap, this.onTermsTap, this.onPrivacyTap});

  final void Function()? onDisclaimerTap;
  final void Function()? onTermsTap;
  final void Function()? onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Disclaimer',
            style: const TextStyle(color: Color.fromARGB(255, 13, 28, 167)),
            recognizer: TapGestureRecognizer()..onTap = onDisclaimerTap ?? () {},
          ),
          const TextSpan(text: '  |  '),
          TextSpan(
            text: 'Terms of Use',
            style: const TextStyle(color: Color.fromARGB(255, 13, 28, 167)),
            recognizer: TapGestureRecognizer()..onTap = onTermsTap ?? () {},
          ),
          const TextSpan(text: '  |  '),
          TextSpan(
            text: 'Privacy Policy',
            style: const TextStyle(color: Color.fromARGB(255, 13, 28, 167)),
            recognizer: TapGestureRecognizer()..onTap = onPrivacyTap ?? () {},
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
