import 'package:flutter/material.dart';
import 'package:pesanmakan/utils/warna.dart';

class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const SearchBarWidget({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextField(
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 13,
        ),
        decoration: InputDecoration(
          hintText: 'Cari',
          hintStyle: TextStyle(
            fontSize: 16,
            color: primaryColor,
          ),

          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 10,
          ),

          prefixIcon: Icon(
            Icons.search,
            size: 18,
            color: primaryColor,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50,
            minHeight: 36,
          ),

          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}