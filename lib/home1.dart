import 'package:beni_suif_firebase/auth_service.dart';
import 'package:beni_suif_firebase/database_service.dart';
import 'package:beni_suif_firebase/home.dart';
import 'package:beni_suif_firebase/models/user_status.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'widgets/user_profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  @override
  void initState() {
    DbSService.instance.setOnline();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presence Status'),
        actions: [
          TextButton.icon(
            onPressed: _signOut,
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            StreamBuilder<DatabaseEvent>(
              stream: DbSService.instance.watchPresence(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
        
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
        
                if (snapshot.hasData) {
                  final value = snapshot.data!.snapshot.value;
                  if (value is Map) {
                    // Convert Map<Object?, Object?> to Map<dynamic, dynamic>
                    final map = Map<dynamic, dynamic>.from(value);
                    final userStatus = UserStatus.fromJson(map);
                    final bool isOnline = userStatus.online ?? false;
                    final lastSeen = userStatus.lastSeen;
        
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.circle,
                            color: isOnline ? Colors.green : Colors.grey,
                            size: 24,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            isOnline ? 'You are Online' : 'You are Offline',
                            style: const TextStyle(fontSize: 20),
                          ),
                          if (!isOnline && lastSeen is int) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Last seen: ${DateTime.fromMillisecondsSinceEpoch(lastSeen)}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ],
                      ),
                    );
                  }
                }
        
                return const Center(child: Text('No presence data found.'));
              },
            ),
        
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => UserProfile(),));
            }, child: Text('User Profile'))
          ],
        ),
      ),
    );
  }

  Future<void> _signOut() async {
    final user = AuthService.instance.currentUser();
    if (user != null) {
      DbSService.instance.setOffline(user.uid);
    }
    await AuthService.instance.logout();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const MyHomePage()),
        (route) => false,
      );
    }
  }
}
