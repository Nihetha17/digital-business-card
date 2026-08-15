import 'package:flutter/material.dart';
import '../services/card_service.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  final designationController = TextEditingController();
  final companyController = TextEditingController();
  final phoneController = TextEditingController();
  final websiteController = TextEditingController();
  final linkedinController = TextEditingController();
  final portfolioController = TextEditingController();
  final bioController = TextEditingController();
  final CardService cardService = CardService();
  bool isLoading = true;
  bool hasCard = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Business Card")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: designationController,
                    decoration: const InputDecoration(labelText: "Designation"),
                  ),

                  TextField(
                    controller: companyController,
                    decoration: const InputDecoration(labelText: "Company"),
                  ),

                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(labelText: "Phone"),
                  ),

                  TextField(
                    controller: websiteController,
                    decoration: const InputDecoration(labelText: "Website"),
                  ),

                  TextField(
                    controller: linkedinController,
                    decoration: const InputDecoration(labelText: "LinkedIn"),
                  ),

                  TextField(
                    controller: portfolioController,
                    decoration: const InputDecoration(labelText: "Portfolio"),
                  ),

                  TextField(
                    controller: bioController,
                    decoration: const InputDecoration(labelText: "Bio"),
                    maxLines: 3,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () async {
                      final cardData = {
                        "designation": designationController.text,
                        "company": companyController.text,
                        "phone": phoneController.text,
                        "website": websiteController.text,
                        "linkedin": linkedinController.text,
                        "portfolio": portfolioController.text,
                        "bio": bioController.text,
                      };

                      if (hasCard) {
                        print("Updating Card...");
                        await cardService.updateCard(cardData);
                      } else {
                        print("Creating Card...");
                        await cardService.createCard(cardData);
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            hasCard
                                ? "Card Updated Successfully"
                                : "Card Created Successfully",
                          ),
                        ),
                      );

                      setState(() {
                        hasCard = true;
                      });
                    },
                    child: Text(hasCard ? "Update Card" : "Create Card"),
                  ),
                ],
              ),
            ),
    );
  }

  @override
  void initState() {
    super.initState();
    loadCard();
  }

  Future<void> loadCard() async {
    try {
      final result = await cardService.getMyCard();

      if (result.containsKey("_id")) {
        hasCard = true;

        designationController.text = result["designation"] ?? "";
        companyController.text = result["company"] ?? "";
        phoneController.text = result["phone"] ?? "";
        websiteController.text = result["website"] ?? "";
        linkedinController.text = result["linkedin"] ?? "";
        portfolioController.text = result["portfolio"] ?? "";
        bioController.text = result["bio"] ?? "";
      }
    } catch (e) {
      print(e);
    }

    setState(() {
      isLoading = false;
    });
  }
}
