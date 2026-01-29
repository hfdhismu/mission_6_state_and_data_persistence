import 'package:flutter/material.dart';

class TripDetailPage extends StatelessWidget {
  const TripDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF102A43),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _headerImage(context),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _titleSection(),
                  const SizedBox(height: 16),
                  _infoRow(),
                  const SizedBox(height: 16),
                  _detailSection(),
                  const SizedBox(height: 16),
                  _priceSection(context),
                  const SizedBox(height: 20),
                  _hotelSection(),
                  const SizedBox(height: 24),
                  _footer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER IMAGE =================
  Widget _headerImage(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          'https://images.unsplash.com/photo-1549692520-acc6669e2f0c',
          height: 260,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: 40,
          left: 16,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // ✅ BACK YANG BENAR
              },
            ),
          ),
        ),
      ],
    );
  }

  // ================= TITLE =================
  Widget _titleSection() {
    return const Text(
      'Golden Pavilion',
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ================= INFO ROW =================
  Widget _infoRow() {
    return Row(
      children: const [
        _InfoItem(icon: Icons.location_on, label: 'Kyoto, Japan'),
        SizedBox(width: 12),
        _InfoItem(icon: Icons.person, label: '45,024 Visitor'),
        SizedBox(width: 12),
        _InfoItem(icon: Icons.star, label: '5.0'),
      ],
    );
  }

  // ================= DETAIL =================
  Widget _detailSection() {
    return const Text(
      'Embark on a tranquil journey to Japan’s iconic Kinkaku-ji Temple, also known as the Golden Pavilion. Set against the serene backdrop of Kyoto’s lush gardens and reflecting its golden splendor across the calm waters of the surrounding lake, this architectural marvel offers a peaceful harmony of nature, art, and spiritual reflection.',
      style: TextStyle(
        color: Colors.white70,
        fontSize: 14,
        height: 1.5,
      ),
    );
  }

  // ================= PRICE + BOOK =================
  Widget _priceSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Trip Price',
              style: TextStyle(color: Colors.white54),
            ),
            Text(
              '\$500',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/booking'); // ✅ KE BOOKING
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF808EE4),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Booked Now!',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  // ================= HOTEL =================
  Widget _hotelSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hotel nearest Golden Pavilion',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _hotelCard(
          'Uehon Hotel Kyoto',
          '¥47.500',
          'https://images.unsplash.com/photo-1566073771259-6a8506099945',
        ),
        const SizedBox(height: 12),
        _hotelCard(
          'Kyoto Resort & Hotel',
          '¥131.000',
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb',
        ),
      ],
    );
  }

  Widget _hotelCard(String title, String price, String image) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: const TextStyle(color: Color(0xFF808EE4)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================= FOOTER =================
  Widget _footer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Divider(color: Colors.white24),
        SizedBox(height: 12),
        Text(
          'Enjoy your trip with glorious service\nfrom hafidh.co.id',
          style: TextStyle(color: Colors.white),
        ),
        SizedBox(height: 8),
        Text(
          'Jl. Raya Pajajaran No.88, Kec. Taman Sari,\nBogor Tengah, Kota Bogor, Jawa Barat 16127',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
        SizedBox(height: 12),
        Text(
          '©2026 Wanderly. All Rights Reserved',
          style: TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ],
    );
  }
}

// ================= INFO ITEM =================
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}