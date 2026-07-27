import 'package:contacst_note/contacts.dart';
import 'package:contacst_note/contacts_Items.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final Contacst contact;
  final bool isSelected;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.contact,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: isSelected
              ? Border.all(color: Colors.blue, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? Colors.blue.withOpacity(0.3)
                  : Colors.black,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Contacts_Items(contact),
      ),
    );
  }
}