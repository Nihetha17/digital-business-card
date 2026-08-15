import 'package:flutter/material.dart';
import '../services/card_service.dart';
import '../services/contact_service.dart';

class PublicCardScreen extends StatefulWidget {
  final String cardId;

  const PublicCardScreen({super.key, required this.cardId});

  @override
  State<PublicCardScreen> createState() => _PublicCardScreenState();
}

class _PublicCardScreenState extends State<PublicCardScreen> {
  final CardService cardService = CardService();
  final ContactService contactService = ContactService();

  Map<String, dynamic>? cardData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    print("PublicCardScreen opened");
    print("Card ID: ${widget.cardId}");

    loadCard();
  }

  Future<void> loadCard() async {
    try {
      print("Loading card: ${widget.cardId}");

      final data = await cardService.getPublicCard(widget.cardId);

      print("Data received: $data");

      setState(() {
        cardData = data;
        isLoading = false;
      });
    } catch (e) {
      print("ERROR: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scanned Business Card")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : cardData == null
          ? const Center(child: Text("Card Not Found"))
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
                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            final result = await contactService.saveContact(
                              cardData!['_id'],
                            );

                            print(result);

                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    result['message'] ?? "Contact Saved",
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text("Save Contact"),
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
