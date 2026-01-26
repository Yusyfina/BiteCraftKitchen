import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class AdminHeader extends StatelessWidget {
  final String nama;
  final String? photoBase64;
  final VoidCallback onEdit;

  const AdminHeader({
    super.key,
    required this.nama,
    required this.onEdit,
    this.photoBase64,
  });

  @override
  Widget build(BuildContext context) {
    ImageProvider? avatar;

    if (photoBase64 != null && photoBase64!.isNotEmpty) {
      avatar = MemoryImage(base64Decode(photoBase64!));
    }

    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [secondaryColor, primaryColor]),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onEdit,
            child: CircleAvatar(
              radius: 32,
              backgroundColor: Colors.white,
              backgroundImage: avatar,
              child: avatar == null
                  ? const Icon(Icons.person, size: 32, color: primaryColor)
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            nama,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}