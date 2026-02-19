// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import '../../core/model/contact_model.dart';
import '../../core/db/database_helper.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_snackbar.dart';
import '../widgets/app_dialog.dart';
import 'add_edit_contact_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactDetailScreen extends StatefulWidget {
  final Contact contact;

  const ContactDetailScreen({super.key, required this.contact});

  @override
  State<ContactDetailScreen> createState() => _ContactDetailScreenState();
}

class _ContactDetailScreenState extends State<ContactDetailScreen> {
  late Contact contact;

  @override
  void initState() {
    super.initState();
    contact = widget.contact;
  }

  Future<void> toggleFavorite() async {
    contact.isFavorite = contact.isFavorite == 1 ? 0 : 1;

    await DatabaseHelper.instance.updateContact(contact);

    setState(() {});
  }

  Future<void> callContact() async {
    final uri = Uri.parse("tel:${contact.phone}");
    
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      AppSnackbar.show(
        context,
        message: "Cannot place call",
        isError: true,
      );
    }
  }

  Future<void> deleteContact() async {
    try{
      await DatabaseHelper.instance.deleteContact(contact.id!);

      if(mounted) {
      Navigator.pop(context, true);
      AppSnackbar.show(
        context,
        message: "Contact Deleted",
      );
    }
    } catch (e) {
      AppSnackbar.show(
        context,
        message: "Failed to delete contact",
        isError: true,
      );
    }
  }

  Future<void> refreshContact() async {
    try{
      contact = await DatabaseHelper.instance.getContactById(contact.id!);
      setState(() {});
    }
    catch (e) {
      AppSnackbar.show(
        context,
        message: "Something went wrong",
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditContactScreen(contact: contact),
                ),
              );
              
              refreshContact();
            },
          ),

          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => AppDialog.confirm(
              context,
              title: "Delete",
              message: "Delete this contact?",
            ).then((confirmed) {
              if (confirmed == true) {
                deleteContact();
              }
            }),
          ),
        ],
      ),

      body: Padding(
        padding: const .all(AppSpacing.lg),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(
                contact.name.isNotEmpty
                ? contact.name[0].toUpperCase()
                : "?",
                style: const TextStyle(fontSize: 28),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            Text(
              contact.name,
              style: Theme.of(context)
                    .textTheme
                    .titleLarge
            ),

            const SizedBox(height: AppSpacing.xs),
            Text(contact.phone, style: AppTextStyles.body,),
            
            if(contact.email != null && contact.email!.isNotEmpty)
            Text(contact.email ?? "-", style: AppTextStyles.body,),

            const SizedBox(height: AppSpacing.md),

            Row(
              mainAxisAlignment: .center,
              children: [
                IconButton(
                  icon: const Icon(Icons.call, color: Colors.green,),
                  onPressed: callContact,
                ),

                IconButton(
                  icon: Icon(
                    contact.isFavorite == 1
                        ? Icons.star
                        : Icons.star_border,
                    color: contact.isFavorite == 1 ? AppColors.secondary : AppColors.unSelected,
                  ),
                  onPressed: toggleFavorite,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
