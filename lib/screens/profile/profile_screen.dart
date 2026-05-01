import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../services/notification_service.dart';
import '../privacy_policy_screen.dart';
import '../terms_conditions_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true; // Default to true

  @override
  void initState() {
    super.initState();
    _loadNotificationPreference();
  }

  Future<void> _loadNotificationPreference() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        if (doc.exists && doc.data() != null && (doc.data() as Map).containsKey('notificationsEnabled')) {
          setState(() {
            _notificationsEnabled = doc['notificationsEnabled'];
          });
        } else {
             // If field doesn't exist, assume enabled and subscribe (optional, but consistent with default)
             _updateNotificationPreference(true); 
        }
      } catch (e) {
        debugPrint("Error loading notification preference: $e");
      }
    }
  }

  Future<void> _updateNotificationPreference(bool enabled) async {
    setState(() {
      _notificationsEnabled = enabled;
    });

    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'notificationsEnabled': enabled,
        }, SetOptions(merge: true));

        if (enabled) {
          await NotificationService.subscribeToTopic('all_users');
        } else {
          await NotificationService.unsubscribeFromTopic('all_users');
        }
      } catch (e) {
        debugPrint("Error updating notification preference: $e");
        // Revert UI on error if needed
        setState(() {
          _notificationsEnabled = !enabled;
        });
        if(mounted){
             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to update settings')));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text('BPS Member: ${FirebaseAuth.instance.currentUser?.displayName ?? "Guest"}'),
            accountEmail: Text(FirebaseAuth.instance.currentUser?.phoneNumber ?? FirebaseAuth.instance.currentUser?.email ?? 'No Information'),
            currentAccountPicture: const CircleAvatar(child: Icon(Icons.person)),
          ),
          SwitchListTile(
            value: _notificationsEnabled,
            title: const Text('Push Notifications'),
            onChanged: _updateNotificationPreference,
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Change Password'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Privacy Policy'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Terms & Conditions'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TermsConditionsScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
