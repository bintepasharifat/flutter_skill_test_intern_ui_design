import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/category_tab.dart';
import '../widgets/best_for_you_card.dart';
import '../widgets/near_house_card.dart';
import '../widgets/drawer_menu.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerMenu(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLocationRow(),
                const SizedBox(height: 20),
                _buildSearchBar(),
                const SizedBox(height: 30),
                _buildCategoryTabs(),
                const SizedBox(height: 41),
                _sectionTitle('Near from you'),
                const SizedBox(height: 19),
                _nearHouseList(),
                const SizedBox(height: 54),
                _sectionTitle('Best for you'),
                const SizedBox(height: 19),
                const BestForYouCard(
                  image: 'assets/image/ksenia-balandina 1.png',
                  title: 'Orchard House',
                  price: 'Rp. 2.500.000.000 / Year',
                  beds: 6,
                  baths: 8,
                ),
                const SizedBox(height: 15),
                const BestForYouCard(
                  image: 'assets/image/Orchad House.png',
                  title: 'The Hollies House',
                  price: 'Rp. 2.000.000.000 / Year',
                  beds: 5,
                  baths: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location',
              style: GoogleFonts.poppins(
                color: const Color(0xff838383),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  'Jakarta',
                  style: GoogleFonts.poppins(
                    color: const Color(0xff000000),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: Color(0xff838383),
                  weight: 24,
                ),
              ],
            ),
          ],
        ),
        Stack(
          children: [
            Icon(Icons.notifications_none, size: 28),
            Positioned(
              right: 3,
              top: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xffF7F7F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search address, or near you',
                hintStyle: TextStyle(color: Color(0xff858585), fontSize: 12),
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: const Color(0xffA0DAFB),
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        CategoryTab(
          text: 'House',
          isSelected: true,
          backgroundColor: Color(0xffA0DAFB),
          textColor: Color(0xffFFFFFF),
          fontSize: 16,
        ),
        CategoryTab(
          text: 'Apartment',
          isSelected: false,
          backgroundColor: Color(0xffF7F7F7),
          textColor: Color(0xff858585),
          fontSize: 12,
        ),
        CategoryTab(
          text: 'Hotel',
          isSelected: false,
          backgroundColor: Color(0xffF7F7F7),
          textColor: Color(0xff858585),
          fontSize: 12,
        ),
        CategoryTab(
          text: 'Villa',
          isSelected: false,
          backgroundColor: Color(0xffF7F7F7),
          textColor: Color(0xff858585),
          fontSize: 14,
        ),
      ],
    );
  }

  Widget _nearHouseList() {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          NearHouseCard(
            title: 'Dreamsville House',
            address: 'JL Sultan Iskandar Muda',
            imagePath: 'assets/image/home.png',
          ),
          NearHouseCard(
            title: 'Ascot House',
            address: 'JL Cilandak Tengah',
            imagePath: 'assets/image/home.png',
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Text(
          'See more',
          style: GoogleFonts.poppins(
            color: const Color(0xff858585),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
