import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Privacy Policy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              '1. Introduction\n'
              'Welcome to Bhagyalakshmi Pat Sanstha ("we", "our", "us"). We are committed to protecting your privacy and ensuring your personal information is handled in a safe and responsible manner.\n\n'
              '2. Information We Collect\n'
              'To provide you with our banking and financial services, we may collect the following types of information:\n'
              '- Personal Identification Information: Name, address, phone number, email address, date of birth, and government-issued ID numbers.\n'
              '- Financial Information: Bank account details, transaction history, credit score, and income details.\n'
              '- Device Information: IP address, device model, operating system, and unique device identifiers when you use our mobile application.\n\n'
              '3. How We Use Your Information\n'
              'We use your information for the following purposes:\n'
              '- To process your transactions and manage your accounts.\n'
              '- To verify your identity and prevent fraud.\n'
              '- To communicate with you regarding your account, updates, and offers.\n'
              '- To comply with legal and regulatory requirements.\n\n'
              '4. Data Security\n'
              'We implement robust security measures to protect your data from unauthorized access, alteration, disclosure, or destruction. However, no method of transmission over the internet or electronic storage is 100% secure.\n\n'
              '5. Sharing of Information\n'
              'We do not sell your personal information. We may share your information with:\n'
              '- Service Providers: Third-party vendors who assist us in operating our business (e.g., payment processors, data analytics).\n'
              '- Legal Authorities: If required by law or to protect our rights and safety.\n\n'
              '6. Your Rights\n'
              'You have the right to access, correct, or request deletion of your personal information, subject to legal retention requirements.\n\n'
              '7. Changes to This Policy\n'
              'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new policy on this page.\n\n'
              'Contact Us\n'
              'If you have any questions about this Privacy Policy, please contact us at support@bpsinfo.com.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
