import 'package:flutter/material.dart';

class DashboardSearch extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const DashboardSearch({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: TextField(
        onChanged: onChanged,

        style: const TextStyle(
          fontSize: 16,
        ),

        decoration: InputDecoration(
          hintText: "Search conversations...",

          hintStyle: TextStyle(
            color: Colors.grey.shade500,
          ),

          prefixIcon: Icon(
            Icons.search_rounded,
            color: colorScheme.primary,
          ),

          suffixIcon: IconButton(
            onPressed: () {},

            icon: Icon(
              Icons.tune_rounded,
              color: colorScheme.primary,
            ),
          ),

          filled: true,
          fillColor: colorScheme.surface,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 18,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide(
              color: colorScheme.primary,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}