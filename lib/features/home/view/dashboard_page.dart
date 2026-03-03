import 'package:flutter/material.dart';
import 'package:jarkly/core/storage/app_storage.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FutureBuilder<String?>(
        future: AppStorage.instance.secureStorageRead(
          '${SecureStorageKey.fcmToken}',
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Text('No token found');
          }

          return Text('token: ${snapshot.data}');
        },
      ),
    );
  }
}
