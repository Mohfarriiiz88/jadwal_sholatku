import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SplashHeader extends StatelessWidget {
  const SplashHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // background image
        Container(
          height: 360,
          decoration: const BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(36),
              bottomRight: Radius.circular(36),
            ),
            // image can be added with DecorationImage if available
          ),
        ),
        Positioned(
          left: 20,
          top: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Starting To Live\nWith The Al-Qur'an",
                  style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.w600)),
              SizedBox(height: 12),
              Text("Selamat datang di Jadwal Sholatku", style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ],
    );
  }
}
