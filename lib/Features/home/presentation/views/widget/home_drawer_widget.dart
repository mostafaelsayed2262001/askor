import 'package:askor/core/const/constants.dart';
import 'package:askor/core/utils/app_router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Widget homeDrawerWidget(){
  return Drawer(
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
            GoRouter.of(AppRouter.navigatorKey.currentContext! ).pop();
          },
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('Settings'),
          onTap: () {
            if (kDebugMode) print("Settings clicked!");
            GoRouter.of(AppRouter.navigatorKey.currentContext! ).pop();
          },
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Profile'),
          onTap: () {
            if (kDebugMode) print("Profile clicked!");
            GoRouter.of(AppRouter.navigatorKey.currentContext! ).pop();
          },
        ),

        Divider(),
        ListTile(
          leading: Icon(Icons.logout),
          title: Text('Log Out'),
          onTap: () {
            if (kDebugMode) print("Logging out...");
            // Add your logout logic here, e.g., Supabase, Firebase, etc.
            GoRouter.of(AppRouter.navigatorKey.currentContext! ).pop();
          },
        ),
      ],
    ),
  );
}