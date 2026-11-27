import 'package:flutter/material.dart';
import 'package:manarat/features/prayer/prayer_times_view.dart';
import 'package:manarat/features/prayer/prayer_tracking_view.dart';
import 'package:manarat/l10n/app_localizations.dart';

class PrayerPage extends StatelessWidget {
  const PrayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.navPrayer),
          bottom: TabBar(
            tabs: [
              Tab(text: s.prayerTimes),
              Tab(text: s.trackingTitle),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PrayerTimesView(),
            PrayerTrackingView(),
          ],
        ),
      ),
    );
  }
}
