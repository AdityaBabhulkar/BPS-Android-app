import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Terms and Conditions',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              '1. Introduction\n'
              'These Terms and Conditions govern your use of the services provided by Bhagyalakshmi Pat Sanstha ("we", "us", "our") via our mobile application and website. By accessing or using our services, you agree to be bound by these terms.\n\n'
              '2. Account Usage\n'
              '- You must be at least 18 years old to open an account with us.\n'
              '- You are responsible for maintaining the confidentiality of your account credentials.\n'
              '- You agree to notify us immediately of any unauthorized use of your account.\n\n'
              '3. Services\n'
              'We offer various financial services including savings accounts, loans, and deposits. We reserve the right to modify or discontinue any service at any time without prior notice.\n\n'
              '4. User Conduct\n'
              'You agree not to use our services for any unlawful purpose or in any way that interrupts, damages, or impairs our services.\n\n'
              '5. Limitation of Liability\n'
              'To the fullest extent permitted by law, Bhagyalakshmi Pat Sanstha shall not be liable for any indirect, incidental, special, consequential, or punitive damages, or any loss of profits or revenues.\n\n'
              '6. Governing Law\n'
              'These Terms shall be governed by and construed in accordance with the laws of India.\n\n'
              '7. Changes to Terms\n'
              'We reserve the right to modify these terms at any time. Your continued use of the service after any such changes constitutes your acceptance of the new Terms and Conditions.\n\n'
              'Contact Information\n'
              'For any queries regarding these Terms, please contact us at support@bpsinfo.com.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
