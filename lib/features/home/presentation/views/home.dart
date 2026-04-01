import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_project/core/providers/hospitals_provider.dart';
import 'package:the_project/features/details/presentation/views/doctor_details_screen.dart';
import 'package:the_project/features/home/presentation/widgets/home_banner_slider.dart';
import 'package:the_project/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:the_project/features/home/presentation/widgets/home_header.dart';
import 'package:the_project/features/home/presentation/widgets/home_search_bar.dart';
import 'package:the_project/features/home/presentation/widgets/hospital_card.dart';
import 'package:the_project/features/home/presentation/widgets/section_header.dart';
import '../../../../core/providers/doctors_provider.dart';
import '../widgets/doctor_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctorsAsync = ref.watch(doctorsProvider);
    final hospitalsAsync = ref.watch(hospitalsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const HomeBottomNav(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header: Location, Search, and Banner
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: 5,
                  left: 20,
                  right: 20,
                  top: 20,
                ),
                child: Column(
                  children: [
                    HomeHeader(),
                    SizedBox(height: 10),
                    HomeSearchBar(),
                    SizedBox(height: 8),
                    HomeBannerSlider(),
                  ],
                ),
              ),
            ),

            // Doctors Section
            const SliverToBoxAdapter(child: SectionHeader(title: "Doctors")),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 170,
                child: doctorsAsync.when(
                  data: (doctors) => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    itemCount: doctors.length,
                    itemBuilder: (context, index) => InkWell(
                      child: DoctorCard(doctor: doctors[index]),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DoctorDetailsPage(index: index),
                          ),
                        );
                      },
                    ),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text("Error: $err")),
                ),
              ),
            ),

            // Medical Centers Section
            const SliverToBoxAdapter(child: SizedBox(height: 1)),
            const SliverToBoxAdapter(
              child: SectionHeader(title: "Nearby Medical Centers"),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 230, // الارتفاع المناسب لكارت المستشفى
                child: hospitalsAsync.when(
                  data: (hospitals) => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemCount: hospitals.length,
                    itemBuilder: (context, index) =>
                        HospitalCard(hospital: hospitals[index]),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text("Error: $err")),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),

            // هنا يمكنك إضافة الـ Hospital List بنفس الأسلوب
          ],
        ),
      ),
    );
  }
}
