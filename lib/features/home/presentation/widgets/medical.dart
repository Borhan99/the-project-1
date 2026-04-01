// : SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Doctors List
//               SizedBox(
//                 height: 120,
//                 child: doctorsAsync.when(
//                   data: (list) => ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: list.length,
//                     itemBuilder: (context, index) => DoctorCard(doctor: list[index]),
//                   ),
//                   loading: () => const Center(child: CircularProgressIndicator()),
//                   error: (e, _) => Text("Error: $e"),
//                 ),
//               ),

//               const SizedBox(height: 30),
//               const Text("Nearby Medical Centers", 
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
//               const SizedBox(height: 16),

//               // Hospitals List
//               SizedBox(
//                 height: 250,
//                 child: hospitalsAsync.when(
//                   data: (list) => ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: list.length,
//                     itemBuilder: (context, index) {
//                       final item = list[index];
//                       return Container(
//                         width: 240,
//                         margin: const EdgeInsets.only(right: 16),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             ClipRRect(
//                               borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//                               child: Image.network(item.image, height: 140, width: double.infinity, fit: BoxFit.cover),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.all(12),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
//                                   Text(item.location.toString().split('.').last, style: const TextStyle(fontSize: 12)),
//                                   Row(
//                                     children: [
//                                       const Icon(Icons.star, color: Colors.orange, size: 14),
//                                       Text(" ${item.rating} (${item.reviewsCount} Reviews)"),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                   loading: () => const Center(child: CircularProgressIndicator()),
//                   error: (e, _) => Text("Error: $e"),
//                 ),
//               ),
//             ],
//           ),
//         ),
   