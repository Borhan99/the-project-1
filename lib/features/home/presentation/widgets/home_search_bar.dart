import 'package:flutter/material.dart';
import 'package:the_project/features/search/presentation/views/search.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => DoctorListPage()),
          );
        },
        decoration: InputDecoration(
          enabled: true,
          icon: Icon(Icons.search, color: Colors.grey),
          hintText: "Search doctor...",
          border: InputBorder.none,
        ),
      ),
    );
  }
}
