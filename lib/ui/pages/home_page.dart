import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/home/home_bloc.dart';
import '../../blocs/home/home_event.dart';
import '../../blocs/home/home_state.dart';
import '../../repositories/prayer_repository.dart';
import '../widgets/location_header.dart';
import '../widgets/prayer_card.dart';
import '../../models/prayer_time.dart';
import '../pages/jadwal_sholat_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Use repository from context? here we instantiate for demo
    final repository = PrayerRepository();
    return BlocProvider(
      create: (_) => HomeBloc(repository: repository)..add(HomeRequested()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Jadwal Sholatku")),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeLoaded) {
              // For demo, load prayer times locally using repository
              return FutureBuilder<List<PrayerTime>>(
                future: repository.fetchPrayerTimes(state.date, state.location),
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final times = snapshot.data ?? [];
                  return Column(
                    children: [
                      LocationHeader(location: state.location, date: state.date),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Jadwal Sholat Hari Ini", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 12),
                                // Simple progress / ilustrasi
                                LinearProgressIndicator(value: 0.35, color: Theme.of(context).primaryColor),
                                const SizedBox(height: 12),
                                ...times.take(3).map((t) => PrayerCard(prayer: t)).toList(),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => JadwalSholatPage(location: state.location, date: state.date)));
                                    },
                                    child: const Text("Lihat Semua"),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
            } else if (state is HomeError) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
