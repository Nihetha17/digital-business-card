import 'package:flutter/material.dart';
import '../services/contact_service.dart';
import 'contact_details_screen.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final ContactService contactService = ContactService();

  List contacts = [];
  List filteredContacts = [];

  final searchController = TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future<void> loadContacts() async {
    try {
      final data = await contactService.getContacts();

      print("DATA = $data");

      setState(() {
        contacts = data;
        filteredContacts = data;
        isLoading = false;
      });
    } catch (e) {
      print("ERROR: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  void searchContact(String value) {
    setState(() {
      filteredContacts = contacts.where((contact) {
        final designation = contact['cardId']['designation']
            .toString()
            .toLowerCase();

        final company = contact['cardId']['company'].toString().toLowerCase();

        return designation.contains(value.toLowerCase()) ||
            company.contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Contacts")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: searchController,
                    onChanged: searchContact,
                    decoration: const InputDecoration(
                      hintText: "Search Contacts",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                Expanded(
                  child: filteredContacts.isEmpty
                      ? const Center(child: Text("No Contacts Found"))
                      : ListView.builder(
                          itemCount: filteredContacts.length,
                          itemBuilder: (context, index) {
                            final card = filteredContacts[index]['cardId'];

                            return Card(
                              margin: const EdgeInsets.all(10),
                              child: ListTile(
                                title: Text(card['designation'] ?? ''),
                                subtitle: Text(card['company'] ?? ''),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ContactDetailsScreen(card: card),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
