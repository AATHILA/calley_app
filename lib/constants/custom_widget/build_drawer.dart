import 'package:flutter/material.dart';
import '../../helpers/user_helper.dart';
import '../../screens/homepage.dart';
import '../../main.dart';
import 'build_drawer_item.dart';

final List<DrawerItem> drawerItems = [
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/getting_started.png'),
    title: 'Getting Started',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/sync_data.png'),
    title: 'Sync Data',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/gamification.png'),
    title: 'Gamification',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/send_logs.png'),
    title: 'Send Logs',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/settings.png'),
    title: 'Settings',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/help.png'),
    title: 'Help?',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/cancel_subscription.png'),
    title: 'Cancel Subscription',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/about_us.png'),
    title: 'About Us',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/privacy_policy.png'),
    title: 'Privacy Policy',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/version.png'),
    title: 'Version 1.01.52',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/share_app.png'),
    title: 'Share App',
    onTap: () {},
  ),
  DrawerItem(
    icon: AssetImage('assets/icons/drawer/logout.png'),
    title: 'Logout',
    onTap: () {},
  ),
];

Widget buildDrawer(BuildContext context) {
  final bottomNavHeight = width * 0.18;

  return Container(
    margin: EdgeInsets.only(bottom: bottomNavHeight, top: width * 0.06),
    child: Drawer(
      child: Column(
        children: [
          FutureBuilder<Map<String, String>>(
      future: UserDataHelper.getUserData(),
      builder: (context, snapshot) {
        String userName = 'Loading...';
        String userEmail = 'Loading...';

        if (snapshot.connectionState == ConnectionState.done) {
          userName = snapshot.data?['username'] ?? 'User';
          userEmail = snapshot.data?['email'] ?? '';
        }

        return Container(
          width: width * 0.6,
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                height: width * 0.12,
                width: width * 0.12,
                child: Center(
                  child: Image.asset("assets/images/profile.png"),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 16),
                        children: [
                          TextSpan(
                            text: UserDataHelper.toBeginningSentence(userName),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          TextSpan(
                            text: ' • ',
                            style: TextStyle(color: Colors.orangeAccent),
                          ),
                          TextSpan(
                            text: 'Personal',
                            style: TextStyle(color: Colors.orangeAccent),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      userEmail,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: width * 0.028,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: drawerItems.length + 1,
              itemBuilder: (context, index) {
                if (index == 7) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                        child: Text(
                          'App Info',
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  );
                }

                final actualIndex =
                    index > 7 ? index - 1 : index; // Skip divider position
                final item = drawerItems[actualIndex];

                return buildDrawerItem(
                  icon: item.icon,
                  title: item.title,
                  onTap: item.onTap,
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
