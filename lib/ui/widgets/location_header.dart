import 'package:flutter/material.dart';
import '../../models/location_model.dart';

class LocationHeader extends StatelessWidget {
  final LocationModel location;
  final DateTime date;
  const LocationHeader({super.key, required this.location, required this.date});

  @override
  Widget build(BuildContext context) {
    // Simple header showing city and date; you can add Hijri conversion here
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, size: 20, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(child: Text(location.city, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
          Text("${date.day}/${date.month}/${date.year}", style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
