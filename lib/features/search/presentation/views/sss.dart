// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/search_provider.dart';
// import '../widgets/doctor_card.dart';

// class DoctorsSearchPage extends ConsumerWidget {
//   const DoctorsSearchPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // استماع لحالة الـ Provider (Loading, Error, Data)
//     final doctorsState = ref.watch(doctorsNotifierProvider);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text("All Doctors", style: TextStyle(color: Colors.black)),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               onChanged: (val) => ref.read(doctorsNotifierProvider.notifier).searchDoctors(val),
//               decoration: InputDecoration(
//                 hintText: "Search doctor...",
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: doctorsState.when(
//               data: (list) => ListView.builder(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: list.length,
//                 itemBuilder: (context, index) => DoctorCard(doctor: list[index]),
//               ),
//               loading: () => const Center(child: CircularProgressIndicator()),
//               error: (err, stack) => Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Something went wrong"),
//                     TextButton(
//                       onPressed: () => ref.invalidate(doctorsNotifierProvider),
//                       child: const Text("Retry"),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }