import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_project/core/providers/hospitals_provider.dart';
import 'package:the_project/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:the_project/features/home/presentation/widgets/hospital_card.dart';

class MapPage extends ConsumerWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hospitalsAsync = ref.watch(hospitalsProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const HomeBottomNav(),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/MapImage.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            
            SizedBox(
              height: 500,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned(
                    top: 100,
                    left: 45,
                    height: 51,
                    width: 44,
                    child: Image.asset(
                      "assets/images/LocationImage.png",
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.location_on, size: 44, color: Colors.red),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    left: 220,
                    height: 51,
                    width: 44,
                    child: Image.asset(
                      "assets/images/LocationImage2.png",
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.location_on, size: 44, color: Colors.red),
                    ),
                  ),
                  Positioned(
                    top: 220,
                    left: 90,
                    height: 51,
                    width: 44,
                    child: Image.asset(
                      "assets/images/LocationImage3.png",
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.location_on, size: 44, color: Colors.red),
                    ),
                  ),
                  Positioned(
                    top: 300,
                    left: 120,
                    
                    
                    child: Image.asset(
                      "assets/images/LocationImage.png",
                      errorBuilder: (context, error, stackTrace) {
                        print(
                          "Failed to load image: $error",
                        ); 
                        return Icon(
                          Icons.location_on,
                          size: 44,
                          color: Colors.red,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 230,
              child: hospitalsAsync.when(
                data: (hospitals) => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: hospitals.length,
                  itemBuilder: (context, index) =>
                      HospitalCard(hospital: hospitals[index]),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(child: Text("Error: $err")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
