import 'package:flutter/material.dart';
import 'package:the_project/features/Booking/presentation/views/my_bookings.dart';
import 'package:the_project/features/details/presentation/views/doctor_details_screen.dart';

import 'package:the_project/features/home/presentation/views/home.dart';
import 'package:the_project/features/map/presentation/views/map.dart';
import 'package:the_project/features/profile/presentation/views/profile_page.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (value) {
        if (value == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else if (value == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MapPage()),
          );
        } else if (value == 2) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MyBookingsPage()),
          );
        } else if (value == 3) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => ProfilePage()),
          );
        }
      },
      backgroundColor: Color(0xFFFFFFFF),
      selectedItemColor: const Color(0xFF4B5563),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ""),
        BottomNavigationBarItem(
          icon: Icon(Icons.location_on_outlined),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month_outlined),
          label: "",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
      ],
    );
  }
}
