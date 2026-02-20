import 'package:flutter/material.dart';
import '../models/trip.dart';

class TripDetailPage extends StatelessWidget {
  const TripDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Trip trip =
        ModalRoute.of(context)!.settings.arguments as Trip;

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
                  _titleSection(trip),
                  const SizedBox(height: 16),
                  _infoRow(trip),
                  const SizedBox(height: 16),
                  _detailSection(),
                  const SizedBox(height: 16),
                  _priceSection(context, trip),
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
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ],
    );
  }

  // ================= TITLE =================
  Widget _titleSection(Trip trip) {
    return Text(
      trip.title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ================= INFO ROW =================
  Widget _infoRow(Trip trip) {
    return Row(
      children: [
        _InfoItem(icon: Icons.location_on, label: trip.destination),
        const SizedBox(width: 12),
        const _InfoItem(icon: Icons.star, label: '5.0'),
      ],
    );
  }

  // ================= DETAIL =================
  Widget _detailSection() {
    return const Text(
      'Enjoy your wonderful journey with Wanderly. '
      'Your trip has been carefully planned for the best experience.',
      style: TextStyle(
        color: Colors.white70,
        fontSize: 14,
        height: 1.5,
      ),
    );
  }

  // ================= PRICE + BOOK =================
  Widget _priceSection(BuildContext context, Trip trip) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trip Price',
              style: TextStyle(color: Colors.white54),
            ),
            Text(
              '\$${trip.price}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/booking',
              arguments: trip,
            );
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
            'Book Now!',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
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
