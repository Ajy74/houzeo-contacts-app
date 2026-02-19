// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import '../../core/db/database_helper.dart';
import '../../core/model/contact_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/validators.dart';
import '../widgets/custom_text_field.dart';

class AddEditContactScreen extends StatefulWidget {
  final Contact? contact;

  const AddEditContactScreen({super.key, this.contact});

  @override
  State<AddEditContactScreen> createState() => _AddEditContactScreenState();
}

class _AddEditContactScreenState extends State<AddEditContactScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  bool isFavorite = false;

  @override
  void initState() {
    super.initState();

    if (widget.contact != null) {
      final c = widget.contact!;
      nameCtrl.text = c.name;
      phoneCtrl.text = c.phone;
      emailCtrl.text = c.email ?? '';
      isFavorite = c.isFavorite == 1;
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  Future<void> saveContact() async {
    if (!_formKey.currentState!.validate()) return;

    final contact = Contact(
      id: widget.contact?.id,
      name: nameCtrl.text.trim(),
      phone: phoneCtrl.text.trim(),
      email: emailCtrl.text.trim().isEmpty? null: emailCtrl.text.trim(),
      isFavorite: isFavorite ? 1 : 0,
    );

    try{
      if (widget.contact == null) {
        await DatabaseHelper.instance.insertContact(contact);
      } else {
        await DatabaseHelper.instance.updateContact(contact);
      }
    }
    catch (e) {
      AppSnackbar.show(
        context,
        message: "Save failed",
        isError: true,
      );
    }

    if(mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.contact != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Contact" : "Add Contact"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const .all(AppSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.md),

                CustomTextField(
                  controller: nameCtrl,
                  label: "Name",
                  validator: Validators.required,
                ),
                const SizedBox(height: AppSpacing.lg),
        
                CustomTextField(
                  controller: phoneCtrl,
                  label: "Phone",
                  validator: Validators.phone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: AppSpacing.lg),
        
                CustomTextField(
                  controller: emailCtrl,
                  label: "Email",
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppSpacing.lg),
        
                SwitchListTile(
                  contentPadding: .all(0),
                  activeThumbColor: AppColors.background,
                  activeTrackColor: AppColors.primary,
                  inactiveThumbColor: AppColors.primary,
                  inactiveTrackColor: AppColors.background,
                  trackOutlineColor: WidgetStatePropertyAll(AppColors.primary.withValues(alpha: .5)),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: isFavorite,
                  onChanged: (v) => setState(() => isFavorite = v),
                  title: Text(
                    "Mark as Favorite",
                    style: AppTextStyles.title.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
        
                const SizedBox(height: AppSpacing.lg),
        
                ElevatedButton(
                  onPressed: saveContact,
                  child: Text(isEdit ? "Update" : "Save"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
