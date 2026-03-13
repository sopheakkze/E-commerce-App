import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool allowNotifications = false;
  bool emailNotifications = false;
  bool orderNotifications = false;
  bool generalNotifications = false;

  void _updateAllow(bool value) {
    setState(() {
      allowNotifications = value;

      // If master is off, turn off all children
      if (!allowNotifications) {
        emailNotifications = false;
        orderNotifications = false;
        generalNotifications = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool childrenEnabled = allowNotifications;

    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEFEFEF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),   // or Navigator.pop(context);
        ),
        centerTitle: true,
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Column(
        children: [
          /// MAIN CONTENT – scrollable
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  _buildNotificationTile(
                    title: "Allow Notifications",
                    subtitle:
                        "Receive important updates and alerts directly from the app.",
                    value: allowNotifications,
                    onChanged: _updateAllow,
                  ),
                  const SizedBox(height: 12),
                  _buildNotificationTile(
                    title: "Email Notifications",
                    subtitle:
                        "Get updates and information sent to your email inbox.",
                    value: emailNotifications,
                    enabled: childrenEnabled,
                    onChanged: (v) =>
                        setState(() => emailNotifications = v),
                  ),
                  const SizedBox(height: 12),
                  _buildNotificationTile(
                    title: "Order Notifications",
                    subtitle:
                        "Stay informed about your order status and delivery updates.",
                    value: orderNotifications,
                    enabled: childrenEnabled,
                    onChanged: (v) =>
                        setState(() => orderNotifications = v),
                  ),
                  const SizedBox(height: 12),
                  _buildNotificationTile(
                    title: "General Notifications",
                    subtitle:
                        "Receive general updates, reminders, and important app news.",
                    value: generalNotifications,
                    enabled: childrenEnabled,
                    onChanged: (v) =>
                        setState(() => generalNotifications = v),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          /// SAVE BUTTON – fixed at bottom (like My Address)
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  // TODO: Save notification preference logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Notification settings saved"),
                    ),
                  );
                },
                child: const Text(
                  "Save settings",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          /// Text section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          /// Switch
          Switch(
            value: value,
            activeColor: Colors.black,
            onChanged: enabled ? onChanged : null,
          ),
        ],
      ),
    );
  }
}