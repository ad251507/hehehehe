import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'image_preview_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              // ignore: use_build_context_synchronously
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// WELCOME TEXT
            Text(
              "Welcome 👋",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              user?.email ?? "",
              style: const TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 30),

            /// BUTTONS
            _homeButton(
  icon: Icons.camera_alt,
  title: "Capture Image",
  subtitle: "Take a photo of board or notes",
  

              onTap: () async {
  final ImagePicker picker = ImagePicker();

  final XFile? photo = await picker.pickImage(
    source: ImageSource.camera,
    imageQuality: 80,
  );

  if (photo == null) {
    // User cancelled camera
    return;
  }

  final File imageFile = File(photo.path);

  Navigator.push(
    // ignore: use_build_context_synchronously
    context,
    MaterialPageRoute(
      builder: (context) => ImagePreviewScreen(imageFile: imageFile),
    ),
  );
},

            ),

            const SizedBox(height: 16),

            _homeButton(
              icon: Icons.note,
              title: "My Notes",
              subtitle: "View all uploaded notes",
              onTap: () {
                // STEP 7 will be here
              },
            ),

            const SizedBox(height: 16),

            _homeButton(
              icon: Icons.search,
              title: "Search Notes",
              subtitle: "Search text inside notes",
              onTap: () {
                // STEP 8 will be here
              },
            ),
          ],
        ),
      ),
    );
  }

  /// REUSABLE BUTTON WIDGET
  Widget _homeButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.cyanAccent,
              child: Icon(icon, color: Colors.black, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white60),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
