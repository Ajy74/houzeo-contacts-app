import 'package:flutter/material.dart';
import '../../core/model/contact_model.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ContactTile extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  final VoidCallback toggleFav;

  const ContactTile({
    super.key,
    required this.contact,
    required this.onTap,
    required this.toggleFav,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, 
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: ListTile(
          leading: CircleAvatar(
            child: Text(contact.name[0].toUpperCase()),
          ),
        
          title: Text(
            contact.name,
            style: AppTextStyles.title,
          ),
        
          subtitle: Text(contact.phone),
        
          trailing: InkWell(
            onTap: toggleFav,
            child: Icon(
              contact.isFavorite == 1
                  ? Icons.star
                  : Icons.star_border,
              color: contact.isFavorite == 1 ? AppColors.secondary: AppColors.unSelected,
            ),
          ),
        ),
      ),
    );
  }
}
