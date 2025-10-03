import 'package:flutter/material.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // The app bar is simplified to match the image's style
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            // Handle drawer open
          },
        ),
        title: const Text('Dashboard', style: TextStyle(color: Colors.black)),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.headset_mic_outlined, color: Colors.black),
            onPressed: () {
              // Handle support
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              // Handle notifications
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 1. Welcome Banner
            const WelcomeBanner(userName: 'Swati'),
            const SizedBox(height: 20),

            // 2. Load Number to Call Card
            const LoadNumberCard(),
            const SizedBox(height: 30),

            // 3. Primary Action Button
            ElevatedButton(
              onPressed: () {
                // Handle "Start Calling Now" action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E88E5), // A shade of blue
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Star Calling Now', // Corrected typo from image: Start Calling Now
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),

      // 4. WhatsApp Button (Simulated Floating Action Button Area)
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 65), // Adjust padding for nav bar
        child: FloatingActionButton.extended(
          onPressed: () {
            // Handle WhatsApp action
          },
          heroTag: 'whatsapp_tag', // Important for multiple FABS
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: const BorderSide(color: Colors.grey, width: 0.5),
          ),
          label: const Text(
            'WhatsApp',
            style: TextStyle(color: Colors.black),
          ),
          icon: const Icon(Icons.access_alarm_outlined, color: Colors.green), // Placeholder for WhatsApp icon
        ),
      ),

      // 5. Bottom Navigation Bar
      bottomNavigationBar: const CalleyBottomNavBar(),
    );
  }
}

// Custom Widget for the Welcome Banner
class WelcomeBanner extends StatelessWidget {
  final String userName;

  const WelcomeBanner({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1E88E5), // Blue background
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          // Placeholder for the User Avatar (using a simple Icon)
          const CircleAvatar(
            backgroundColor: Colors.white,
            radius: 30,
            child: Icon(Icons.person, color: Color(0xFFFF5722), size: 35), // Placeholder woman icon
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Hello $userName',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Text(
                'Welcome to Calley!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Custom Widget for the Load Number Card
class LoadNumberCard extends StatelessWidget {
  const LoadNumberCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Card Title
            const Text(
              'LOAD NUMBER TO CALL',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                letterSpacing: 1.2,
              ),
            ),
            const Divider(height: 25, thickness: 1.0, indent: 80, endIndent: 80),

            // Instructions Text
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.5,
                ),
                children: [
                  TextSpan(text: 'Visit '),
                  TextSpan(
                    text: 'https://app.getcalley.com',
                    style: TextStyle(
                      color: Color(0xFF1E88E5),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: ' to upload numbers that you wish to call using Calley Mobile App.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Image Placeholder (You would replace this with an actual Image.asset or Image.network)
            Image.asset("assets/images/image_dashboard.png")
          ],
        ),
      ),
    );
  }
}

// Custom Widget for the Bottom Navigation Bar
class CalleyBottomNavBar extends StatelessWidget {
  const CalleyBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    // The design has a prominent, raised, circular center button
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(), // Optional: for a proper FAB integration
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          buildNavItem(Icons.home_outlined, 'Home', 0, 0),
          buildNavItem(Icons.person_outline, 'Contacts', 1, 0),
          // The middle space is reserved for the large button in the Stack/Scaffold FAB area
          const SizedBox(width: 48),
          buildNavItem(Icons.call_outlined, 'Call', 3, 0),
          buildNavItem(Icons.calendar_today_outlined, 'Schedule', 4, 0),
        ],
      ),
    );
  }

  Widget buildNavItem(IconData icon, String label, int index, int selectedIndex) {
    // Determine if this item is the "Play" button design, which is handled
    // by the Scaffold's FAB, but we'll include a placeholder logic here.
    bool isPlayButton = index == 2;

    // The center play button is a full circle and is handled separately
    if (isPlayButton) {
      return Container(
        // This is where the elevated blue circle goes
        decoration: BoxDecoration(
            color: const Color(0xFF1E88E5), // Blue background
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ]
        ),
        padding: const EdgeInsets.all(10),
        child: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
      );
    }

    // Regular items
    return Expanded(
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: index == selectedIndex ? Colors.blue : Colors.grey),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: index == selectedIndex ? Colors.blue : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}