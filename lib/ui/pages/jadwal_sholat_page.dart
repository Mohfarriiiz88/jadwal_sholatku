import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/location_model.dart';
import '../../repositories/prayer_repository.dart';
import '../../blocs/jadwal_sholat/jadwal_bloc.dart';
import '../../blocs/jadwal_sholat/jadwal_event.dart';
import '../../blocs/jadwal_sholat/jadwal_state.dart';
import '../widgets/prayer_list.dart';

class JadwalSholatPage extends StatelessWidget {
  final LocationModel location;
  final DateTime date;
  const JadwalSholatPage({super.key, required this.location, required this.date});

  @override
  Widget build(BuildContext context) {
    final repository = PrayerRepository();
    return BlocProvider(
      create: (_) => JadwalBloc(repository: repository)..add(LoadJadwal(date: date, location: location)),
      child: Scaffold(
        appBar: AppBar(title: const Text("Jadwal Sholat")),
        body: BlocBuilder<JadwalBloc, JadwalState>(
          builder: (context, state) {
            if (state is JadwalLoading || state is JadwalInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is JadwalLoaded) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Text("Tanggal: ${state.date.day}/${state.date.month}/${state.date.year}"),
                    const SizedBox(height: 12),
                    PrayerList(times: state.times),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(onPressed: () => context.read<JadwalBloc>().add(PrevDay()), child: const Text("Prev Day")),
                        ElevatedButton(onPressed: () => context.read<JadwalBloc>().add(NextDay()), child: const Text("Next Day")),
                      ],
                    )
                  ],
                ),
              );
            } else if (state is JadwalError) {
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
