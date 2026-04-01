import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_project/core/providers/doctors_provider.dart';
import 'package:the_project/features/home/presentation/views/home.dart';
import 'package:the_project/features/home/presentation/widgets/home_bottom_nav.dart';

import '../widgets/booking_card.dart';

class MyBookingsPage extends ConsumerWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctorsAsync = ref.watch(doctorsProvider);

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: const Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'My Bookings',
          style: TextStyle(
            color: Color(0xFF1A2536),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: doctorsAsync.when(
        data: (doctors) => ListView.builder(
          itemCount: doctors.length,
          itemBuilder: (context, index) {
            final dates = [
              "May 22, 2023 - 10.00 AM",
              "June 14, 2023 - 15.00 PM",
              "June 21, 2023 - 10.00 AM",
            ];
            return BookingCard(
              doctor: doctors[index],
              date: dates[index % dates.length],
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: HomeBottomNav(),

      // BottomNavigationBar(
      //   type: BottomNavigationBarType.fixed,
      //   selectedItemColor: const Color(0xFF1A2536),
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.location_on_outlined),
      //       label: '',
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: ''),
      //     BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
      //   ],
      // ),
    );
  }
}
