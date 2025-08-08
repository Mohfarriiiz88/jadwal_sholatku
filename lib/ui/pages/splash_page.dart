import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/splash/splash_bloc.dart';
import '../../blocs/splash/splash_event.dart';
import '../../blocs/splash/splash_state.dart';
import '../widgets/splash_header.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../pages/home_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Trigger splash start
    context.read<SplashBloc>().add(SplashStarted());

    return Scaffold(
      body: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashLoaded) {
            // Navigate to home with fade
            Navigator.of(context).pushReplacement(_createRoute(const HomePage()));
          }
        },
        child: Column(
          children: const [
            SplashHeader(),
            Spacer(),
            Padding(
              padding: EdgeInsets.all(24.0),
              child: Text("Mulai untuk melihat jadwal sholat Anda", textAlign: TextAlign.center),
            ),
            SizedBox(height: 12),
            // Tombol Mulai (alternatif untuk melewati splash)
            // Tapi kita navigasikan otomatis setelah SplashLoaded
          ],
        ),
      ),
    );
  }

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondary) => page,
      transitionsBuilder: (context, animation, secondary, child) {
        final fade = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
        return FadeTransition(opacity: fade, child: child);
      },
    );
  }
}
