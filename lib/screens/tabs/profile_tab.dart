import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Fake data for the doctor's profile
    const String doctorName = "Dr. Evelyn Reed";
    const String specialization = "Cardiologist";
    const String doctorAvatarUrl = "https://randomuser.me/api/portraits/women/44.jpg";

    return Scaffold(
      // Use a custom scroll view for more complex layouts
      body: CustomScrollView(
        slivers: [
          // SliverAppBar gives us the cool collapsing header effect
          SliverAppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            expandedHeight: 240.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                doctorName,
                style: TextStyle(
                  color: theme.textTheme.displayLarge?.color,
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: const NetworkImage(doctorAvatarUrl),
                      // Add a fallback background color
                      backgroundColor: Colors.grey[800],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      doctorName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      specialization,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // SliverToBoxAdapter lets us add regular widgets into a CustomScrollView
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.medical_services_rounded, color: Colors.blueAccent),
                          title: const Text("Specialization"),
                          subtitle: const Text(specialization),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.email_rounded, color: Colors.greenAccent),
                          title: const Text("Email"),
                          subtitle: const Text("evelyn.reed@vitalink.com"),
                        ),
                         const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.phone_rounded, color: Colors.orangeAccent),
                          title: const Text("Phone"),
                          subtitle: const Text("+1 (555) 123-4567"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Settings",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.edit_rounded),
                          title: const Text("Edit Profile"),
                          trailing: const Icon(Icons.arrow_forward_ios_rounded),
                          onTap: () {
                            // TODO: Navigate to Edit Profile Page
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: Icon(Icons.logout_rounded, color: Colors.redAccent),
                          title: const Text("Log Out"),
                          onTap: () {
                            // TODO: Implement logout functionality
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}