// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import '../../core/db/database_helper.dart';
import '../../core/model/contact_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/app_snackbar.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/contact_tile.dart';
import '../widgets/empty_state.dart';
import 'add_edit_contact_screen.dart';
import 'contact_detail_screen.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final searchCtrl = TextEditingController();
  List<Contact> allContacts = [];
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  Future<void> loadContacts() async {
    try{
      allContacts = await DatabaseHelper.instance.getAllContacts();
      contacts = allContacts;
      setState(() {});
    }
    catch (e) {
      AppSnackbar.show(
        context,
        message: "Failed to load contacts",
        isError: true,
      );
    }
  }

  Future<void> toggleFavorite(Contact contact) async {
    contact.isFavorite = contact.isFavorite == 1 ? 0 : 1;

    await DatabaseHelper.instance.updateContact(contact);

    loadContacts();
  }

  void onSearch(String value) {
    contacts = allContacts
        .where((c) => c.name.toLowerCase().contains(value.toLowerCase()) ||
            c.phone.contains(value))
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contacts")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: AppSearchBar(
              controller: searchCtrl,
              onChanged: onSearch,
            ),
          ),
          
          Expanded(
            child: contacts.isEmpty
            ? const EmptyState(
                message: "No Contacts Found",
              )
            : ListView.separated(
                itemCount: contacts.length,
                itemBuilder: (_, i) => ContactTile(
                  contact: contacts[i],
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ContactDetailScreen(contact: contacts[i]),
                      ),
                    );

                    loadContacts();
                  },
                  toggleFav: () => toggleFavorite(contacts[i]),
                ),
                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const .symmetric(horizontal: AppSpacing.md),
                    child: Divider(color: AppColors.black.withValues(alpha: .07),),
                  );
                },
              ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditContactScreen(),
            ),
          );

          loadContacts();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
