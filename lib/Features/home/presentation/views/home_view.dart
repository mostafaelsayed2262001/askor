import 'package:askor/Features/home/presentation/views/widget/home_app_bar_widget.dart';
import 'package:askor/Features/home/presentation/views/widget/home_view_body.dart';
import 'package:askor/core/const/constants.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBarWidget(),

      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: kSecondaryColor),
              child: Container(
                width: double.infinity,

                alignment: Alignment.bottomLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.max,

                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 40),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Welcome!',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      'user@email.com',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                GoRouter.of(context).pop();
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                if (kDebugMode) print("Settings clicked!");
                Navigator.pop(context); // Close drawer
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                if (kDebugMode) print("Profile clicked!");
                Navigator.pop(context); // Close drawer
              },
            ),

            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Log Out'),
              onTap: () {
                if (kDebugMode) print("Logging out...");
                // Add your logout logic here, e.g., Supabase, Firebase, etc.
                Navigator.pop(context); // Close drawer
              },
            ),
          ],
        ),
      ),
      body: HomeViewBody(),
    );
  }
}
