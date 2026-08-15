import 'package:flutter/material.dart';

class ContactDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> card;

  const ContactDetailsScreen({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card['designation'] ?? '',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text("🏢 Company: ${card['company'] ?? ''}"),

                const SizedBox(height: 10),

                Text("📞 Phone: ${card['phone'] ?? ''}"),

                const SizedBox(height: 10),

                Text("🌐 Website: ${card['website'] ?? ''}"),

                const SizedBox(height: 10),

                Text("💼 LinkedIn: ${card['linkedin'] ?? ''}"),

                const SizedBox(height: 10),

                Text("🧑‍💻 Portfolio: ${card['portfolio'] ?? ''}"),

                const SizedBox(height: 20),

                const Text(
                  "Bio",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),

                const SizedBox(height: 8),

                Text(card['bio'] ?? ''),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
