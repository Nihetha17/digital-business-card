import 'package:flutter/material.dart';
import '../services/card_service.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ViewCardScreen extends StatefulWidget {
  const ViewCardScreen({super.key});

  @override
  State<ViewCardScreen> createState() => _ViewCardScreenState();
}

class _ViewCardScreenState extends State<ViewCardScreen> {
  final CardService cardService = CardService();

  Map<String, dynamic>? cardData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCard();
  }

  Future<void> loadCard() async {
    try {
      final data = await cardService.getMyCard();

      setState(() {
        cardData = data;
        isLoading = false;
      });
    } catch (e) {
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Business Card")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : cardData == null
          ? const Center(child: Text("No Card Found"))
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cardData!['designation'] ?? '',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(cardData!['company'] ?? ''),

                      Text(cardData!['phone'] ?? ''),

                      Text(cardData!['website'] ?? ''),

                      Text(cardData!['linkedin'] ?? ''),

                      Text(cardData!['portfolio'] ?? ''),

                      const SizedBox(height: 10),

                      Text(cardData!['bio'] ?? ''),

                      const SizedBox(height: 30),

                      Center(
                        child: QrImageView(
                          data: cardData!['_id'] ?? '',
                          version: QrVersions.auto,
                          size: 200,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Center(
                        child: Text(
                          "Scan to view this business card",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
