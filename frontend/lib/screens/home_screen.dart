import 'package:flutter/material.dart';
import 'card_screen.dart';
import 'view_card_screen.dart';
import 'scan_qr_screen.dart';
import 'public_card_screen.dart';
import 'contacts_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import '../widgets/home_card.dart';
import '../services/card_service.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CardService cardService = CardService();

  Map<String, dynamic>? cardData;

  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadCard();
  }

  Future<void> loadCard() async {
    final data = await cardService.getMyCard();

    setState(() {
      cardData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Business Card"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();

              await prefs.remove('token');

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    const Text(
                      "Welcome Back 👋",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      cardData?['designation'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      cardData?['company'] ?? '',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 25),

                    Row(
                      children: [
                        StatCard(
                          icon: Icons.visibility,
                          title: "Views",
                          value: "${cardData?['views'] ?? 0}",
                        ),

                        const SizedBox(width: 12),

                        StatCard(
                          icon: Icons.people,
                          title: "Contacts",
                          value: "${cardData?['contactsSaved'] ?? 0}",
                        ),

                        const SizedBox(width: 12),

                        StatCard(
                          icon: Icons.share,
                          title: "Shares",
                          value: "${cardData?['shares'] ?? 0}",
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                    HomeCard(
                      icon: Icons.badge,
                      title: "My Business Card",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ViewCardScreen(),
                          ),
                        );
                      },
                    ),

                    HomeCard(
                      icon: Icons.edit,
                      title: "Edit Business Card",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CardScreen()),
                        );
                      },
                    ),

                    HomeCard(
                      icon: Icons.qr_code_scanner,
                      title: "Scan QR Code",
                      onTap: () async {
                        final cardId = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ScanQrScreen(),
                          ),
                        );

                        if (cardId != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PublicCardScreen(cardId: cardId),
                            ),
                          );
                        }
                      },
                    ),

                    HomeCard(
                      icon: Icons.people,
                      title: "My Contacts",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ContactsScreen(),
                          ),
                        );
                      },
                    ),

                    /// Temporary (remove after testing QR)
                    HomeCard(
                      icon: Icons.bug_report,
                      title: "Test Public Card",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PublicCardScreen(
                              cardId: "6a33afc6c18b3c1787161d43",
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
