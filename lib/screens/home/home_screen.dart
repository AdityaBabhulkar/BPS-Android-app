import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../auth/login_screen.dart';
import '../../models/category_model.dart';
import '../profile/profile_screen.dart';
import '../support/support_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../services/notification_service.dart';
import 'category_detail_screen.dart';
import '../static/about_screen.dart';
import '../../widgets/app_drawer.dart';
import 'chatbot_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _updateFCMToken();
  }

  Future<void> _updateFCMToken() async {
    // Ensure token is up to date for the logged-in user
    if (FirebaseAuth.instance.currentUser == null) return;
    
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) {
      await NotificationService.saveTokenToFirestore(token);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      CategoryModel(id: 'loans', title: 'Loans', icon: Icons.monetization_on, color: Colors.blue),
      CategoryModel(id: 'accounts', title: 'Accounts', icon: Icons.account_balance_wallet, color: Colors.green),
      CategoryModel(id: 'cards', title: 'Cards', icon: Icons.credit_card, color: Colors.purple),
      CategoryModel(id: 'digital', title: 'Digital Banking', icon: Icons.smartphone, color: Colors.orange),
      CategoryModel(id: 'govt', title: 'Govt Schemes', icon: Icons.assured_workload, color: Colors.teal),
      CategoryModel(id: 'insurance', title: 'Insurance', icon: Icons.security, color: Colors.red),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bhagyalakshmi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ChatbotScreen()),
          );
        },
        backgroundColor: Colors.blue[800],
        child: const Icon(Icons.support_agent, color: Colors.white),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search services...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          
          // Categories Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                return _CategoryCard(category: cat);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CategoryDetailScreen(category: category),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(category.icon, size: 32, color: category.color),
            ),
            const SizedBox(height: 12),
            Text(
              category.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
